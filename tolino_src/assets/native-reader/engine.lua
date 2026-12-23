-- Native EPUB engine bridge for Tolino Launchpad.
-- Uses KOReader's CREngine Lua module through LuaJIT FFI/JNA.
-- This file is loaded once by NativeEpubEngine.

local ffi = require("ffi")
local bit = require("bit")
local C = ffi.C

ffi.cdef[[
typedef struct BlitBuffer {
    unsigned int w;
    unsigned int pixel_stride;
    unsigned int h;
    size_t stride;
    uint8_t *data;
    uint8_t config;
} BlitBuffer;
void *calloc(size_t nmemb, size_t size);
void free(void *ptr);
]]

local cre = nil
local doc = nil
local bb = nil
local bbw, bbh = 0, 0
local datadir_g = ""
local last_perf = ""

-- Style settings (set by tr_open / tr_settings).
local st = {
    face = "Droid Serif",
    size = 31,
    linepercent = 100,
    left = 24,
    top = 12,
    right = 24,
    bottom = 12,
    align = "none",
    hyph = 1,
    hyphlang = "en-US",
    indent = 0,
    para = 0,
    embedded = 1,
}
local cur_path, cur_w, cur_h = nil, 0, 0

local function closeDoc()
    if doc then
        pcall(function() doc:closeDocument() end)
        doc = nil
    end
end

local function freeBuffer()
    if bb and bb.data ~= nil then
        pcall(function() C.free(bb.data) end)
        bb = nil
    end
end

local function alignCss(align)
    local css = "html, body { margin: 0 !important; padding: 0 !important; background-color: #ffffff !important; }"
        .. " .pagedjs_page_content > div { margin-left: 0 !important; margin-right: 0 !important; }"
        .. " .x-ebookmaker-cover, .cover, #cover { background-color: #ffffff !important; }"
    if align == "justify" then
        css = css .. " body, p, li { text-align: justify !important; }"
    elseif align == "left" then
        css = css .. " body, p, li { text-align: left !important; }"
    elseif align == "right" then
        css = css .. " body, p, li { text-align: right !important; }"
    elseif align == "center" then
        css = css .. " body, p, li { text-align: center !important; }"
    end
    if st.indent and st.indent > 0 then
        css = css .. string.format(" body p, body div p { text-indent: %.2fem !important; }", st.indent / 100)
    end
    if st.para and st.para > 0 then
        local em = st.para / 100
        css = css .. string.format(" body p { margin-top: %.2fem !important; margin-bottom: %.2fem !important; }", em, em)
    end
    return css
end

local function applyStyle(d)
    if st.face and #st.face > 0 then
        d:setStringProperty("font.face.default", st.face)
    end
    if st.size and st.size > 0 then
        d:setIntProperty("crengine.font.size", st.size)
    end
    if st.linepercent and st.linepercent > 0 then
        d:setDefaultInterlineSpace(st.linepercent)
    else
        d:setDefaultInterlineSpace(100)
    end
    d:setIntProperty("crengine.page.margin.left", st.left)
    d:setIntProperty("crengine.page.margin.top", st.top)
    d:setIntProperty("crengine.page.margin.right", st.right)
    d:setIntProperty("crengine.page.margin.bottom", st.bottom)
    d:setIntProperty("crengine.textlang.hyphenation.enabled", (st.hyph and st.hyph ~= 0) and 1 or 0)
    if st.hyphlang and #st.hyphlang > 0 then
        d:setStringProperty("crengine.textlang.main.lang", st.hyphlang)
    end
    d:setIntProperty("crengine.doc.embedded.styles.enabled", (st.embedded and st.embedded ~= 0) and 1 or 0)
    d:setStyleSheet(datadir_g .. "/epub.css", alignCss(st.align))
end

local function readSettings(face, size, linepercent, left, top, right, bottom, align,
                           hyph, hyphlang, indent, para, embedded)
    if face and #face > 0 then st.face = face end
    if size and size > 0 then st.size = size end
    if linepercent and linepercent >= 0 then st.linepercent = linepercent end
    if left and left >= 0 then st.left = left end
    if top and top >= 0 then st.top = top end
    if right and right >= 0 then st.right = right end
    if bottom and bottom >= 0 then st.bottom = bottom end
    if align and #align > 0 then st.align = align end
    if hyph ~= nil and hyph >= 0 then st.hyph = hyph end
    if hyphlang and #hyphlang > 0 then st.hyphlang = hyphlang end
    if indent ~= nil and indent >= 0 then st.indent = indent end
    if para ~= nil and para >= 0 then st.para = para end
    if embedded ~= nil and embedded >= 0 then st.embedded = embedded end
end

function tr_init(libdir, datadir, cachedir, fonts)
    datadir_g = datadir
    local loader, err = package.loadlib(libdir .. "/libkoreader-monolibtic.so", "luaopen_cre")
    if not loader then
        error("cannot load CREngine module: " .. tostring(err))
    end
    cre = loader()
    pcall(function() cre.setSkipTearDown(true) end)
    cre.initCache(cachedir, 64 * 1024 * 1024, true, 40)
    cre.initHyphDict(datadir .. "/hyph/")
    local count = 0
    for path in string.gmatch(fonts, "[^\r\n]+") do
        local ok = pcall(cre.registerFont, path)
        if ok then count = count + 1 end
    end
    pcall(cre.regularizeRegisteredFontsWeights, false)
    return count
end

function tr_open(path, w, h, face, size, linepercent, left, top, right, bottom, align,
                 hyph, hyphlang, indent, para, embedded)
    closeDoc()
    freeBuffer()
    bbw, bbh = w, h
    cur_path, cur_w, cur_h = path, w, h
    readSettings(face, size, linepercent, left, top, right, bottom, align,
                 hyph, hyphlang, indent, para, embedded)
    doc = assert(cre.newDocView(w, h, 1)) -- PAGE_VIEW_MODE
    -- Keep CREngine's top page header: author/title and the progress/chapter-mark
    -- divider below it. The clock, page number and custom battery icon are
    -- drawn by NativeReaderView on the right side of the page.
    pcall(function() doc:setHeaderInfo(76) end) -- AUTHOR|TITLE|CHAPTER_MARKS
    pcall(function() doc:setBackgroundColor(0xFFFFFF) end)
    doc:setIntProperty("crengine.cache.filesize.min", 65536)
    doc:setIntProperty("crengine.image.scaling.zoomin.block.mode", 0)
    doc:setIntProperty("crengine.image.scaling.zoomin.block.scale", 1)
    doc:setIntProperty("crengine.image.scaling.zoomin.inline.mode", 0)
    doc:setIntProperty("crengine.image.scaling.zoomin.inline.scale", 1)
    doc:setIntProperty("crengine.image.scaling.zoomout.block.mode", 0)
    doc:setIntProperty("crengine.image.scaling.zoomout.block.scale", 1)
    doc:setIntProperty("crengine.image.scaling.zoomout.inline.mode", 0)
    doc:setIntProperty("crengine.image.scaling.zoomout.inline.scale", 1)
    doc:setIntProperty("window.pages.two.visible.as.one.page.number", 1)
    doc:setIntProperty("crengine.render.dpi", 96)
    doc:setStringProperty("crengine.font.fallback.faces", "Droid Sans Fallback,Droid Sans,Noto Sans")
    doc:setIntProperty("crengine.style.space.width.scale.percent", 100)
    applyStyle(doc)
    local t0 = os.clock()
    if not doc:loadDocument(path) then
        error("cannot open document: " .. tostring(path))
    end
    pcall(function() doc:setBackgroundColor(0xFFFFFF) end)
    local t1 = os.clock()
    doc:renderDocument()
    local t2 = os.clock()
    local cache = "?"
    pcall(function() cache = tostring(doc:hasCacheFile()) end)
    last_perf = string.format("loadMs=%d renderMs=%d cache=%s",
        math.floor((t1 - t0) * 1000), math.floor((t2 - t1) * 1000), cache)
    return doc:getPages()
end

local user_fonts_seen = {}
function tr_add_fonts(fonts)
    if not cre then return 0 end
    local count = 0
    for path in string.gmatch(fonts or "", "[^\r\n]+") do
        if not user_fonts_seen[path] then
            user_fonts_seen[path] = true
            local ok = pcall(cre.registerFont, path)
            if ok then count = count + 1 end
        end
    end
    if count > 0 then pcall(cre.regularizeRegisteredFontsWeights, false) end
    return count
end

function tr_perf()
    return last_perf
end

function tr_pages()
    if not doc then return 0 end
    return doc:getPages()
end

function tr_current()
    if not doc then return 0 end
    return doc:getCurrentPage()
end

function tr_goto(page)
    if doc then doc:gotoPage(page + 1) end
end

function tr_render(page)
    if not doc then error("no document open") end
    if page then doc:gotoPage(page + 1) end
    if not bb then
        bb = ffi.new("BlitBuffer")
        bb.w = bbw
        bb.pixel_stride = bbw
        bb.h = bbh
        bb.stride = bbw * 4
        bb.config = bit.bor(bit.lshift(5, 4), 1) -- TYPE_BBRGB32 + allocated
        local data = C.calloc(bbw * bbh * 4, 1)
        if data == nil then error("out of memory") end
        bb.data = ffi.cast("uint8_t *", data)
    end
    doc:drawCurrentPage(bb, true, false, false, false, false)
    return ffi.string(bb.data, bbw * bbh * 4), doc:getCurrentPage()
end

function tr_set_gamma(index)
    if not cre or not cre.setGammaIndex then return 0 end
    if index == nil or index < 0 then index = 0 end
    if index > 56 then index = 56 end
    local ok = pcall(function() cre.setGammaIndex(index) end)
    return ok and 1 or 0
end

function tr_get_gamma()
    if not cre or not cre.getGammaIndex then return -1 end
    local ok, v = pcall(function() return cre.getGammaIndex() end)
    if ok and v then return v end
    return -1
end

function tr_battery(state)
    if doc and state then
        pcall(function() doc:setBatteryState(state) end)
    end
end

function tr_cover()
    if not doc then return "" end
    local ok, data, size = pcall(function() return doc:getCoverPageImageData() end)
    if not ok or data == nil or size == nil then return "" end
    local p = ffi.cast("void *", data)
    local bytes = ffi.string(ffi.cast("const char *", p), size)
    pcall(function() C.free(p) end)
    return bytes
end

function tr_settings(face, size, linepercent, left, top, right, bottom, align,
                     hyph, hyphlang, indent, para, embedded)
    if not doc then return 0 end
    local oldEmbedded = st.embedded
    readSettings(face, size, linepercent, left, top, right, bottom, align,
                 hyph, hyphlang, indent, para, embedded)
    if st.embedded ~= oldEmbedded and cur_path then
        return tr_open(cur_path, cur_w, cur_h, st.face, st.size, st.linepercent,
            st.left, st.top, st.right, st.bottom, st.align,
            st.hyph, st.hyphlang, st.indent, st.para, st.embedded)
    end
    applyStyle(doc)
    pcall(function() doc:setBackgroundColor(0xFFFFFF) end)
    doc:renderDocument()
    return doc:getPages()
end

function tr_toc()
    if not doc then return "" end
    local out = {}
    local function field(item, key, getter)
        local v = nil
        if type(item) == "table" then
            v = item[key]
        end
        if v == nil then
            local ok, res = pcall(function() return item[getter](item) end)
            if ok then v = res end
        end
        return v
    end
    local function walk(items, depth)
        if type(items) ~= "table" then return end
        for _, item in ipairs(items) do
            if type(item) == "table" or type(item) == "userdata" then
                local label = field(item, "label", "getLabel") or field(item, "title", "getTitle") or ""
                local page = field(item, "page", "getPage") or 0
                local level = field(item, "level", "getLevel") or depth
                local clean = tostring(label):gsub("[\t\r\n]+", " ")
                out[#out + 1] = tostring(page) .. "\t" .. tostring(level) .. "\t" .. clean
                local children = field(item, "children", "getChildren")
                if type(children) == "table" then
                    walk(children, depth + 1)
                end
            end
        end
    end
    local ok, toc = pcall(function() return doc:getToc() end)
    if ok and toc ~= nil then
        walk(toc, 0)
    end
    return table.concat(out, "\n")
end

-- ---- Text selection, word lookup and search ----

local function cleanText(s)
    if s == nil then return "" end
    s = tostring(s)
    s = s:gsub("[\r\n\t]+", " ")
    s = s:gsub("^%s+", "")
    s = s:gsub("%s+$", "")
    return s
end

local function clearNativeSelection()
    if doc then pcall(function() doc:clearSelection() end) end
end

local function boxesFor(pos0, pos1)
    local out = {}
    if not doc or not pos0 or not pos1 or pos0 == "" or pos1 == "" then return out end
    local ok, boxes = pcall(function() return doc:getWordBoxesFromPositions(pos0, pos1, true) end)
    if not ok or type(boxes) ~= "table" then return out end
    for _, b in ipairs(boxes) do
        if type(b) == "table" and b.x0 and b.y0 and b.x1 and b.y1 then
            out[#out + 1] = { x0 = b.x0, y0 = b.y0, x1 = b.x1, y1 = b.y1 }
        end
    end
    return out
end

-- Word at page point (x, y).
-- Returns "word\tx0\ty0\tx1\ty1\tpos0\tpos1", or "" when no word is there.
function tr_word_at(x, y)
    if not doc then return "" end
    local ok, res = pcall(function() return doc:getTextFromPositions(x, y, x, y, false, false) end)
    clearNativeSelection()
    if ok and type(res) == "table" then
        local word = cleanText(res.text)
        local pos0 = tostring(res.pos0 or "")
        local pos1 = tostring(res.pos1 or "")
        if word ~= "" and pos0 ~= "" and pos1 ~= "" then
            local boxes = boxesFor(pos0, pos1)
            local x0, y0, x1, y1 = 0, 0, 0, 0
            if #boxes > 0 then
                -- Hyphenated words span lines: pick the box nearest to the point.
                local pick, bestd = boxes[1], nil
                for i = 1, #boxes do
                    local b = boxes[i]
                    local d = 0
                    if y < b.y0 then d = b.y0 - y elseif y > b.y1 then d = y - b.y1 end
                    if bestd == nil or d < bestd then pick, bestd = b, d end
                end
                x0, y0, x1, y1 = pick.x0, pick.y0, pick.x1, pick.y1
            end
            return table.concat({ word, tostring(x0), tostring(y0), tostring(x1), tostring(y1), pos0, pos1 }, "\t")
        end
    end
    -- Fallback to the older word selector when the position call fails.
    local ok2, w = pcall(function() return doc:getWordFromPosition(x, y) end)
    if ok2 and type(w) == "table" and w.word ~= nil then
        local word = cleanText(w.word)
        if word ~= "" and w.x0 then
            local x0, y0, x1, y1 = w.x0, w.y0, w.x1, w.y1
            local px, py = math.floor((x0 + x1) / 2), math.floor((y0 + y1) / 2)
            local ok3, r = pcall(function() return doc:getTextFromPositions(px, py, px, py, false, false) end)
            clearNativeSelection()
            local pos0, pos1 = "", ""
            if ok3 and type(r) == "table" then
                pos0 = tostring(r.pos0 or "")
                pos1 = tostring(r.pos1 or "")
            end
            return table.concat({ word, tostring(x0), tostring(y0), tostring(x1), tostring(y1), pos0, pos1 }, "\t")
        end
    end
    return ""
end

-- Text and line boxes for the selection between page points (x0, y0) and (x1, y1).
-- Returns "" or lines: "text\tpos0\tpos1", then "B\tx0\ty0\tx1\ty1" for each box.
function tr_select(x0, y0, x1, y1)
    if not doc then return "" end
    local ok, res = pcall(function() return doc:getTextFromPositions(x0, y0, x1, y1, false, false) end)
    clearNativeSelection()
    if not ok or type(res) ~= "table" then return "" end
    local text = cleanText(res.text)
    local pos0 = tostring(res.pos0 or "")
    local pos1 = tostring(res.pos1 or "")
    if text == "" or pos0 == "" or pos1 == "" then return "" end
    local out = { table.concat({ text, pos0, pos1 }, "\t") }
    local boxes = boxesFor(pos0, pos1)
    for _, b in ipairs(boxes) do
        out[#out + 1] = table.concat({ "B", tostring(b.x0), tostring(b.y0), tostring(b.x1), tostring(b.y1) }, "\t")
    end
    return table.concat(out, "\n")
end

-- Full text search. Returns one line per hit:
-- "page\tpos0\tpos1\tmatched_text" (page is 1-based, 0 when unknown).
function tr_search(pattern, caseInsensitive, maxHits)
    if not doc or not pattern or pattern == "" then return "" end
    local ci = caseInsensitive and true or false
    local limit = maxHits or 20
    if limit < 1 then limit = 1 end
    local ok, matches = pcall(function() return doc:findAllText(pattern, ci, false, limit, true) end)
    clearNativeSelection()
    if not ok or type(matches) ~= "table" then return "" end
    local out = {}
    for _, m in ipairs(matches) do
        local mstart = type(m) == "table" and m["start"] or nil
        local mend = type(m) == "table" and m["end"] or nil
        if mstart and mend then
            local page = 0
            local okp, p = pcall(function() return doc:getPageFromXPointer(mstart) end)
            if okp and type(p) == "number" then page = p end
            local text = cleanText(m.matched_text or "")
            out[#out + 1] = table.concat({ tostring(page), tostring(mstart), tostring(mend), text }, "\t")
        end
    end
    return table.concat(out, "\n")
end

function tr_clear_selection()
    clearNativeSelection()
    return 1
end

function tr_close()
    closeDoc()
    freeBuffer()
    return 1
end
