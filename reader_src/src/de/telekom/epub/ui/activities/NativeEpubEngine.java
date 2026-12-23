package de.telekom.epub.ui.activities;

import android.content.Context;
import android.content.res.AssetManager;
import android.util.Log;
import com.sun.jna.Function;
import com.sun.jna.Memory;
import com.sun.jna.NativeLibrary;
import com.sun.jna.Pointer;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * Bridge to KOReader's native CREngine engine (LuaJIT + koreader-monolibtic)
 * through JNA. Keeps all book layout and pagination in CREngine.
 */
public final class NativeEpubEngine {
    private static final String TAG = "TOLINO_NATIVE";
    private static final String ASSET_DIR = "native-reader";
    private static final int LUA_GLOBALSINDEX = -10002;
    private static final int RTLD_NOW = 0;
    private static final int RTLD_GLOBAL = 2;

    private static final Charset UTF8 = Charset.forName("UTF-8");
    private static boolean libsLoaded = false;
    private static Object libLock = new Object();

    private final Context context;
    private Pointer L;
    private Function luaGetField;
    private Function luaPushInteger;
    private Function luaPushBoolean;
    private Function luaPushLstring;
    private Function luaPcall;
    private Function luaTolstring;
    private Function luaToInteger;
    private Function luaToNumber;
    private Function luaSetTop;
    private int width;
    private int height;
    private boolean initialized;
    private String lastUserFonts;

    private String userFontList() {
        StringBuilder sb = new StringBuilder();
        try {
            List<UserFonts.Entry> list = UserFonts.list(context);
            for (int i = 0; i < list.size(); i++) {
                if (sb.length() > 0) sb.append((char) 10);
                sb.append(list.get(i).path);
            }
        } catch (Throwable t) {
            Log.w(TAG, "user font scan failed", t);
        }
        return sb.toString();
    }

    private void ensureUserFontsRegistered() {
        String list = userFontList();
        if (list.equals(lastUserFonts)) return;
        lastUserFonts = list;
        if (list.isEmpty()) return;
        try {
            int n = callInt("tr_add_fonts", new Object[]{list});
            Log.i(TAG, "user fonts registered=" + n);
        } catch (Throwable t) {
            Log.w(TAG, "user fonts register failed", t);
        }
    }

    public NativeEpubEngine(Context context) {
        this.context = context;
        ensureLibraries(context);
        createState();
    }

    private static Memory cstring(String s) {
        byte[] bytes = s.getBytes(UTF8);
        Memory m = new Memory(bytes.length + 1);
        m.write(0, bytes, 0, bytes.length);
        m.setByte(bytes.length, (byte) 0);
        return m;
    }

    private static void ensureLibraries(Context ctx) {
        synchronized (libLock) {
            if (libsLoaded) return;
            String dir = ctx.getApplicationInfo().nativeLibraryDir;
            try {
                NativeLibrary dl = NativeLibrary.getInstance("/system/lib/libdl.so");
                Function dlopen = dl.getFunction("dlopen");
                Function dlerror = dl.getFunction("dlerror");
                Pointer h1 = dlopen.invokePointer(new Object[]{
                        cstring(dir + "/libluajit.so"), Integer.valueOf(RTLD_NOW | RTLD_GLOBAL)});
                if (h1 == null) {
                    Pointer e = dlerror.invokePointer(new Object[0]);
                    throw new RuntimeException("dlopen libluajit failed: " + (e == null ? "?" : e.getString(0)));
                }
                Pointer h2 = dlopen.invokePointer(new Object[]{
                        cstring(dir + "/libkoreader-monolibtic.so"), Integer.valueOf(RTLD_NOW | RTLD_GLOBAL)});
                if (h2 == null) {
                    Pointer e = dlerror.invokePointer(new Object[0]);
                    throw new RuntimeException("dlopen monolibtic failed: " + (e == null ? "?" : e.getString(0)));
                }
                libsLoaded = true;
            } catch (Throwable t) {
                Log.e(TAG, "library load failed", t);
                throw new RuntimeException(t);
            }
        }
    }

    private void createState() {
        String dir = context.getApplicationInfo().nativeLibraryDir;
        NativeLibrary lj = NativeLibrary.getInstance(dir + "/libluajit.so");
        Function newState = lj.getFunction("luaL_newstate");
        Function openLibs = lj.getFunction("luaL_openlibs");
        Function loadBuffer = lj.getFunction("luaL_loadbuffer");
        luaGetField = lj.getFunction("lua_getfield");
        luaPushInteger = lj.getFunction("lua_pushinteger");
        luaPushBoolean = lj.getFunction("lua_pushboolean");
        luaPushLstring = lj.getFunction("lua_pushlstring");
        luaPcall = lj.getFunction("lua_pcall");
        luaTolstring = lj.getFunction("lua_tolstring");
        luaToInteger = lj.getFunction("lua_tointeger");
        luaToNumber = lj.getFunction("lua_tonumber");
        luaSetTop = lj.getFunction("lua_settop");

        L = newState.invokePointer(new Object[0]);
        if (L == null) throw new RuntimeException("luaL_newstate failed");
        openLibs.invokeVoid(new Object[]{L});

        byte[] script = readBytesFromStream(openAsset(ASSET_DIR + "/engine.lua"));
        Memory buff = new Memory(script.length + 1);
        buff.write(0, script, 0, script.length);
        buff.setByte(script.length, (byte) 0);
        Memory name = cstring("@native_reader.lua");
        int rc = loadBuffer.invokeInt(new Object[]{L, buff, Integer.valueOf(script.length), name});
        if (rc != 0) {
            throw new RuntimeException("load engine.lua failed: " + luaString(-1));
        }
        rc = luaPcall.invokeInt(new Object[]{L, Integer.valueOf(0), Integer.valueOf(0), Integer.valueOf(0)});
        if (rc != 0) {
            throw new RuntimeException("run engine.lua failed: " + luaString(-1));
        }
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
    }

    public void init(int w, int h) {
        if (initialized) return;
        width = w;
        height = h;
        File dataDir = new File(context.getFilesDir(), "native-reader");
        File hyphDir = new File(dataDir, "hyph");
        if (!hyphDir.exists()) hyphDir.mkdirs();
        copyAssetIfMissing(ASSET_DIR + "/epub.css", new File(dataDir, "epub.css"));
        copyAssetIfMissing(ASSET_DIR + "/html5.css", new File(dataDir, "html5.css"));
        copyAssetIfMissing(ASSET_DIR + "/hyph/languages.json", new File(hyphDir, "languages.json"));
        copyAssetIfMissing(ASSET_DIR + "/hyph/English_US.pattern", new File(hyphDir, "English_US.pattern"));
        copyAssetIfMissing(ASSET_DIR + "/hyph/English_GB.pattern", new File(hyphDir, "English_GB.pattern"));
        copyAssetIfMissing(ASSET_DIR + "/hyph/German.pattern", new File(hyphDir, "German.pattern"));

        File cacheDir = new File(context.getFilesDir(), "native-reader-cache");
        if (!cacheDir.exists()) cacheDir.mkdirs();

        String fonts = fontList();
        int registered = callInt("tr_init", new Object[]{
                context.getApplicationInfo().nativeLibraryDir,
                dataDir.getAbsolutePath(),
                cacheDir.getAbsolutePath(),
                fonts
        });
        initialized = true;
        Log.i(TAG, "tr_init fonts=" + registered + " libdir=" + context.getApplicationInfo().nativeLibraryDir);
        ensureUserFontsRegistered();
    }

    public String getPerf() {
        try {
            return callString("tr_perf", new Object[0]);
        } catch (Throwable t) {
            return "?";
        }
    }

    private String fontList() {
        String[] names = new String[]{
                "DroidSerif-Regular.ttf", "DroidSerif-Bold.ttf", "DroidSerif-Italic.ttf", "DroidSerif-BoldItalic.ttf",
                "DroidSans.ttf", "DroidSans-Bold.ttf", "DroidSansMono.ttf", "DroidSansFallback.ttf",
                "DroidNaskh-Regular.ttf", "FiraSansOT-Regular.otf", "FiraSansOT-Bold.otf",
                "FiraSansOT-Italic.otf", "FiraSansOT-BoldItalic.otf",
                "NotoSans-Regular.ttf", "NotoSans-Bold.ttf", "NotoSans-Italic.ttf", "NotoSans-BoldItalic.ttf",
                "Vollkorn-Regular.otf", "Vollkorn-Bold.otf", "Vollkorn-Italic.otf", "Vollkorn-BoldItalic.otf",
                "Vollkorn-Medium.otf", "Vollkorn-SemiBold.otf", "Vollkorn-ExtraBold.otf", "Vollkorn-Black.otf",
                "BitterPro-Regular.otf", "BitterPro-Bold.otf", "BitterPro-Italic.otf", "BitterPro-BoldItalic.otf",
                "BitterPro-Medium.otf", "BitterPro-SemiBold.otf", "BitterPro-ExtraBold.otf", "BitterPro-Black.otf",
                "BitterPro-Light.otf",
                "Atkinson-Hyperlegible-Regular-102.otf", "Atkinson-Hyperlegible-Bold-102.otf",
                "Atkinson-Hyperlegible-Italic-102.otf", "Atkinson-Hyperlegible-BoldItalic-102.otf",
                "OpenDyslexic-Regular.otf", "OpenDyslexic-Bold.otf",
                "OpenDyslexic-Italic.otf", "OpenDyslexic-BoldItalic.otf",
                "Ubuntu-Regular.ttf", "Ubuntu-Bold.ttf", "Ubuntu-Italic.ttf", "Ubuntu-BoldItalic.ttf",
                "Ubuntu-Medium.ttf", "Ubuntu-Light.ttf",
                "Texturina-Regular.otf", "Texturina-Bold.otf", "Texturina-Italic.otf", "Texturina-BoldItalic.otf",
                "Texturina-Medium.otf", "Texturina-SemiBold.otf", "Texturina-ExtraBold.otf", "Texturina-Black.otf",
                "Texturina-Light.otf"
        };
        StringBuilder sb = new StringBuilder();
        int n = 0;
        for (int i = 0; i < names.length; i++) {
            File f = new File("/system/fonts/" + names[i]);
            if (f.exists()) {
                if (n > 0) sb.append('\n');
                sb.append(f.getAbsolutePath());
                n++;
            }
        }
        return sb.toString();
    }

    public int openBook(String path, int w, int h) {
        return openBook(path, w, h, "Droid Serif", 31, 100, 24, 12, 24, 12, "none");
    }

    public int openBook(String path, int w, int h, String face, int size, int linePercent,
                        int left, int top, int right, int bottom, String align) {
        return openBook(path, w, h, face, size, linePercent, left, top, right, bottom, align,
                true, "en-US", 0, 0, true);
    }

    public int openBook(String path, int w, int h, String face, int size, int linePercent,
                        int left, int top, int right, int bottom, String align,
                        boolean hyphOn, String hyphLang, int indentPct, int paraPct, boolean embeddedStyle) {
        width = w;
        height = h;
        ensureUserFontsRegistered();
        int pages = callInt("tr_open", new Object[]{
                path, Integer.valueOf(w), Integer.valueOf(h),
                face, Integer.valueOf(size), Integer.valueOf(linePercent),
                Integer.valueOf(left), Integer.valueOf(top), Integer.valueOf(right), Integer.valueOf(bottom),
                align, Integer.valueOf(hyphOn ? 1 : 0), hyphLang == null ? "" : hyphLang,
                Integer.valueOf(indentPct), Integer.valueOf(paraPct),
                Integer.valueOf(embeddedStyle ? 1 : 0)
        });
        Log.i(TAG, "opened " + path + " pages=" + pages + " size=" + w + "x" + h
                + " face=" + face + " sizePx=" + size + " line=" + linePercent + " align=" + align
                + " hyph=" + hyphOn + ":" + hyphLang + " indent=" + indentPct + " para=" + paraPct
                + " embedded=" + embeddedStyle);
        return pages;
    }

    public int getPageCount() {
        return callInt("tr_pages", new Object[0]);
    }

    public int getCurrentPage() {
        return callInt("tr_current", new Object[0]);
    }

    public void goToPage(int page) {
        callVoid("tr_goto", new Object[]{Integer.valueOf(page)});
    }

    public byte[] renderPage(int page) {
        return callBytes("tr_render", new Object[]{Integer.valueOf(page)});
    }

    public boolean setGamma(int index) {
        try {
            return callInt("tr_set_gamma", new Object[]{Integer.valueOf(index)}) != 0;
        } catch (Throwable t) {
            Log.w(TAG, "setGamma failed", t);
            return false;
        }
    }

    public int getGamma() {
        try {
            return callInt("tr_get_gamma", new Object[0]);
        } catch (Throwable t) {
            Log.w(TAG, "getGamma failed", t);
            return -1;
        }
    }

    public void setBatteryState(int state) {
        try {
            callVoid("tr_battery", new Object[]{Integer.valueOf(state)});
        } catch (Throwable t) {
            Log.w(TAG, "battery state failed", t);
        }
    }

    public byte[] getCoverImage() {
        try {
            byte[] b = callBytes("tr_cover", new Object[0]);
            return b != null && b.length > 0 ? b : null;
        } catch (Throwable t) {
            Log.w(TAG, "cover image failed", t);
            return null;
        }
    }

    public int applySettings(String face, int size, int linePercent, int left, int top, int right, int bottom, String align) {
        return applySettings(face, size, linePercent, left, top, right, bottom, align,
                true, "en-US", 0, 0, true);
    }

    public int applySettings(String face, int size, int linePercent, int left, int top, int right, int bottom, String align,
                             boolean hyphOn, String hyphLang, int indentPct, int paraPct, boolean embeddedStyle) {
        ensureUserFontsRegistered();
        return callInt("tr_settings", new Object[]{
                face == null ? "" : face,
                Integer.valueOf(size),
                Integer.valueOf(linePercent),
                Integer.valueOf(left),
                Integer.valueOf(top),
                Integer.valueOf(right),
                Integer.valueOf(bottom),
                align, Integer.valueOf(hyphOn ? 1 : 0), hyphLang == null ? "" : hyphLang,
                Integer.valueOf(indentPct), Integer.valueOf(paraPct),
                Integer.valueOf(embeddedStyle ? 1 : 0)
        });
    }

    public String getToc() {
        return callString("tr_toc", new Object[0]);
    }

    // ---- Text selection, word lookup and search ----

    /** One word on the current page, with its box and CREngine xpointers. */
    public static final class WordBox {
        public final String word;
        public final int x0, y0, x1, y1;
        public final String pos0, pos1;

        WordBox(String word, int x0, int y0, int x1, int y1, String pos0, String pos1) {
            this.word = word;
            this.x0 = x0;
            this.y0 = y0;
            this.x1 = x1;
            this.y1 = y1;
            this.pos0 = pos0;
            this.pos1 = pos1;
        }
    }

    /** Selected text, its xpointers and one box per selected line. */
    public static final class Selection {
        public final String text;
        public final String pos0, pos1;
        public final List<int[]> boxes;

        Selection(String text, String pos0, String pos1, List<int[]> boxes) {
            this.text = text;
            this.pos0 = pos0;
            this.pos1 = pos1;
            this.boxes = boxes;
        }
    }

    /** One search hit: page is 1-based (0 when unknown). */
    public static final class SearchHit {
        public final int page;
        public final String pos0, pos1;
        public final String text;

        SearchHit(int page, String pos0, String pos1, String text) {
            this.page = page;
            this.pos0 = pos0;
            this.pos1 = pos1;
            this.text = text;
        }
    }

    /** Word at page point (x, y) on the current page, or null. */
    public WordBox wordAt(int x, int y) {
        String raw = callString("tr_word_at", new Object[]{Integer.valueOf(x), Integer.valueOf(y)});
        if (raw == null || raw.isEmpty()) return null;
        String[] p = raw.split("\t", 7);
        if (p.length < 7 || p[0].isEmpty()) return null;
        try {
            return new WordBox(p[0],
                    Integer.parseInt(p[1].trim()), Integer.parseInt(p[2].trim()),
                    Integer.parseInt(p[3].trim()), Integer.parseInt(p[4].trim()),
                    p[5], p[6]);
        } catch (Throwable t) {
            Log.w(TAG, "bad wordAt result: " + raw, t);
            return null;
        }
    }

    /** Selected text between page points (x0, y0) and (x1, y1), or null. */
    public Selection selectRange(int x0, int y0, int x1, int y1) {
        String raw = callString("tr_select", new Object[]{
                Integer.valueOf(x0), Integer.valueOf(y0),
                Integer.valueOf(x1), Integer.valueOf(y1)});
        if (raw == null || raw.isEmpty()) return null;
        String[] lines = raw.split("\n");
        if (lines.length == 0) return null;
        String[] head = lines[0].split("\t", 3);
        if (head.length < 3 || head[0].isEmpty()) return null;
        List<int[]> boxes = new ArrayList<int[]>();
        for (int i = 1; i < lines.length; i++) {
            String[] b = lines[i].split("\t", 5);
            if (b.length < 5 || !"B".equals(b[0])) continue;
            try {
                boxes.add(new int[]{
                        Integer.parseInt(b[1].trim()), Integer.parseInt(b[2].trim()),
                        Integer.parseInt(b[3].trim()), Integer.parseInt(b[4].trim())});
            } catch (Throwable ignored) {}
        }
        return new Selection(head[0], head[1], head[2], Collections.unmodifiableList(boxes));
    }

    /** Search the whole document from the start; returns hit lines (page, xpointers, text). */
    public List<SearchHit> search(String pattern, boolean caseInsensitive, int maxHits) {
        List<SearchHit> out = new ArrayList<SearchHit>();
        if (pattern == null || pattern.isEmpty()) return out;
        if (maxHits < 1) maxHits = 1;
        String raw = callString("tr_search", new Object[]{
                pattern, Boolean.valueOf(caseInsensitive), Integer.valueOf(maxHits)});
        if (raw == null || raw.isEmpty()) return out;
        String[] lines = raw.split("\n");
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].isEmpty()) continue;
            String[] p = lines[i].split("\t", 4);
            if (p.length < 4) continue;
            int page = 0;
            try { page = Integer.parseInt(p[0].trim()); } catch (Throwable ignored) {}
            out.add(new SearchHit(page, p[1], p[2], p[3]));
        }
        return out;
    }

    public void clearSelection() {
        try {
            callVoid("tr_clear_selection", new Object[0]);
        } catch (Throwable t) {
            Log.w(TAG, "clear selection failed", t);
        }
    }

    public void close() {
        try {
            callVoid("tr_close", new Object[0]);
        } catch (Throwable t) {
            Log.w(TAG, "close failed", t);
        }
    }

    private void pushArg(Object arg) {
        if (arg instanceof Integer) {
            luaPushInteger.invokeVoid(new Object[]{L, arg});
        } else if (arg instanceof Boolean) {
            luaPushBoolean.invokeVoid(new Object[]{L, Integer.valueOf(((Boolean) arg).booleanValue() ? 1 : 0)});
        } else if (arg instanceof String) {
            byte[] bytes = ((String) arg).getBytes(UTF8);
            Memory m = new Memory(bytes.length + 1);
            m.write(0, bytes, 0, bytes.length);
            m.setByte(bytes.length, (byte) 0);
            luaPushLstring.invokeVoid(new Object[]{L, m, Integer.valueOf(bytes.length)});
        } else {
            throw new IllegalArgumentException("unsupported arg: " + arg);
        }
    }

    private int invoke(String fn, Object[] args, int nresults) {
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
        luaGetField.invokeVoid(new Object[]{L, Integer.valueOf(LUA_GLOBALSINDEX), cstring(fn)});
        for (int i = 0; i < args.length; i++) pushArg(args[i]);
        int rc = luaPcall.invokeInt(new Object[]{
                L, Integer.valueOf(args.length), Integer.valueOf(nresults), Integer.valueOf(0)});
        if (rc != 0) {
            String err = luaString(-1);
            luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
            throw new RuntimeException(fn + " failed: " + err);
        }
        return rc;
    }

    private String luaString(int idx) {
        try {
            Memory lenMem = new Memory(4);
            Pointer p = luaTolstring.invokePointer(new Object[]{L, Integer.valueOf(idx), lenMem});
            if (p == null) return "(nil)";
            int len = lenMem.getInt(0);
            byte[] out = new byte[len];
            if (len > 0) p.read(0, out, 0, len);
            return new String(out, UTF8);
        } catch (Throwable t) {
            return "(error reading lua string: " + t + ")";
        }
    }

    private int callInt(String fn, Object[] args) {
        invoke(fn, args, 1);
        int v = luaToInteger.invokeInt(new Object[]{L, Integer.valueOf(-1)});
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
        return v;
    }

    private double callNumber(String fn, Object[] args) {
        invoke(fn, args, 1);
        double v = luaToNumber.invokeDouble(new Object[]{L, Integer.valueOf(-1)});
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
        return v;
    }

    private String callString(String fn, Object[] args) {
        invoke(fn, args, 1);
        String v = luaString(-1);
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
        return v;
    }

    private byte[] callBytes(String fn, Object[] args) {
        invoke(fn, args, 1);
        Memory lenMem = new Memory(4);
        Pointer p = luaTolstring.invokePointer(new Object[]{L, Integer.valueOf(-1), lenMem});
        if (p == null) {
            luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
            return null;
        }
        int len = lenMem.getInt(0);
        byte[] out = new byte[len];
        if (len > 0) p.read(0, out, 0, len);
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
        return out;
    }

    private void callVoid(String fn, Object[] args) {
        invoke(fn, args, 0);
        luaSetTop.invokeVoid(new Object[]{L, Integer.valueOf(0)});
    }

    private InputStream openAsset(String name) {
        try {
            return context.getAssets().open(name);
        } catch (IOException e) {
            throw new RuntimeException("missing asset " + name, e);
        }
    }

    private static byte[] readBytesFromStream(InputStream in) {
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            in.close();
            return out.toByteArray();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private void copyAssetIfMissing(String asset, File dest) {
        if (dest.exists() && dest.length() > 0) return;
        try {
            byte[] data = readBytesFromStream(openAsset(asset));
            File parent = dest.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            FileOutputStream fos = new FileOutputStream(dest);
            fos.write(data);
            fos.close();
        } catch (IOException e) {
            throw new RuntimeException("cannot copy asset " + asset, e);
        }
    }
}
