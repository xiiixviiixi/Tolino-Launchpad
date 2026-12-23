package de.telekom.epub.ui.activities;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/** Reads one StarDict dictionary (.ifo + .idx + .dict or .dict.dz). */
final class StarDict {
    private static final Charset UTF8 = Charset.forName("UTF-8");

    private final String baseName;
    private String bookName;
    private String sameTypeSequence = "";
    private int offsetBits = 32;
    private byte[] idx;
    private int[] entryStart;
    private int entryCount;
    private RandomAccessFile dictRaf;
    private boolean dictZip;
    private int chunkLen;
    private int chunkCount;
    private int[] chunkSizes;
    private long[] chunkFileOffsets;

    private StarDict(String baseName) {
        this.baseName = baseName;
    }

    static String readBookName(File ifoFile, String fallback) {
        try {
            Map<String, String> meta = readIfo(ifoFile);
            String name = meta.get("bookname");
            return name != null && !name.isEmpty() ? name : fallback;
        } catch (Throwable t) {
            return fallback;
        }
    }

    private static Map<String, String> readIfo(File f) throws IOException {
        Map<String, String> m = new HashMap<String, String>();
        FileInputStream in = new FileInputStream(f);
        try {
            String text = new String(readAll(in, (int) Math.min(f.length(), 1024 * 1024)), UTF8);
            String[] lines = text.split("\r?\n");
            for (int i = 0; i < lines.length; i++) {
                String line = lines[i];
                int eq = line.indexOf('=');
                if (eq > 0) {
                    m.put(line.substring(0, eq).trim().toLowerCase(Locale.US), line.substring(eq + 1).trim());
                }
            }
        } finally {
            closeQuietly(in);
        }
        return m;
    }

    static StarDict open(File ifo) throws IOException {
        String n = ifo.getName();
        if (!n.toLowerCase(Locale.US).endsWith(".ifo")) throw new IOException("not an ifo file");
        String base = n.substring(0, n.length() - 4);
        StarDict sd = new StarDict(base);
        Map<String, String> meta = readIfo(ifo);
        String name = meta.get("bookname");
        sd.bookName = name != null && !name.isEmpty() ? name : base;
        String seq = meta.get("sametypesequence");
        sd.sameTypeSequence = seq == null ? "" : seq;
        try {
            String bits = meta.get("idxoffsetbits");
            sd.offsetBits = bits == null ? 32 : Integer.parseInt(bits.trim());
        } catch (Throwable t) {
            sd.offsetBits = 32;
        }
        if (sd.offsetBits != 64) sd.offsetBits = 32;

        File dir = ifo.getParentFile();
        File idxFile = new File(dir, base + ".idx");
        File plain = new File(dir, base + ".dict");
        File dz = new File(dir, base + ".dict.dz");
        FileInputStream in = new FileInputStream(idxFile);
        try {
            sd.idx = readAll(in, (int) Math.min(idxFile.length(), Integer.MAX_VALUE));
        } finally {
            closeQuietly(in);
        }
        sd.buildIndex();
        if (plain.isFile() && plain.canRead()) {
            sd.dictRaf = new RandomAccessFile(plain, "r");
            sd.dictZip = false;
        } else if (dz.isFile() && dz.canRead()) {
            sd.dictRaf = new RandomAccessFile(dz, "r");
            sd.dictZip = true;
            sd.parseDictZipHeader();
        } else {
            throw new IOException("missing .dict or .dict.dz");
        }
        return sd;
    }

    String getBookName() {
        return bookName;
    }

    private void buildIndex() {
        List<Integer> starts = new ArrayList<Integer>();
        int pos = 0;
        int recExtra = offsetBits == 64 ? 16 : 8;
        while (pos < idx.length) {
            int nul = indexOfZero(idx, pos);
            if (nul < 0) break;
            int next = nul + 1 + recExtra;
            if (next > idx.length) break;
            starts.add(Integer.valueOf(pos));
            pos = next;
        }
        entryCount = starts.size();
        entryStart = new int[entryCount];
        for (int i = 0; i < entryCount; i++) entryStart[i] = starts.get(i).intValue();
    }

    private static int indexOfZero(byte[] data, int from) {
        for (int i = from; i < data.length; i++) {
            if (data[i] == 0) return i;
        }
        return -1;
    }

    private String wordAt(int i) {
        int s = entryStart[i];
        int nul = indexOfZero(idx, s);
        if (nul < 0) return "";
        return new String(idx, s, nul - s, UTF8);
    }

    private int dataOffsetAt(int i) {
        int s = entryStart[i];
        int nul = indexOfZero(idx, s);
        int p = nul + 1;
        if (offsetBits == 64) return (int) readLongBE(idx, p);
        return readIntBE(idx, p);
    }

    private int dataSizeAt(int i) {
        int s = entryStart[i];
        int nul = indexOfZero(idx, s);
        int p = nul + 1 + (offsetBits == 64 ? 8 : 4);
        return readIntBE(idx, p);
    }

    /** Returns the article texts for a headword (may be more than one). */
    synchronized List<String> lookup(String word) {
        List<String> out = new ArrayList<String>();
        if (word == null || word.isEmpty() || entryCount == 0 || dictRaf == null) return out;
        int lo = 0, hi = entryCount - 1, found = -1;
        while (lo <= hi) {
            int mid = (lo + hi) >>> 1;
            int c = wordAt(mid).compareToIgnoreCase(word);
            if (c < 0) lo = mid + 1;
            else if (c > 0) hi = mid - 1;
            else {
                found = mid;
                break;
            }
        }
        if (found < 0) return out;
        int first = found;
        while (first > 0 && wordAt(first - 1).equalsIgnoreCase(word)) first--;
        for (int i = first; i < entryCount && wordAt(i).equalsIgnoreCase(word); i++) {
            try {
                byte[] raw = readDict(dataOffsetAt(i), dataSizeAt(i));
                String text = decodeArticle(raw);
                if (text != null && !text.isEmpty()) out.add(text);
            } catch (Throwable t) {
                // Skip a broken entry and keep the other entries.
            }
        }
        return out;
    }

    synchronized void close() {
        if (dictRaf != null) {
            try { dictRaf.close(); } catch (IOException ignored) {}
            dictRaf = null;
        }
    }

    private byte[] readDict(int offset, int size) throws IOException {
        if (offset < 0 || size <= 0 || size > 16 * 1024 * 1024) throw new IOException("bad entry bounds");
        if (!dictZip) {
            byte[] out = new byte[size];
            dictRaf.seek(offset);
            dictRaf.readFully(out);
            return out;
        }
        byte[] out = new byte[size];
        int outPos = 0;
        int pos = offset;
        while (outPos < size) {
            int ci = pos / chunkLen;
            int inChunk = pos % chunkLen;
            if (ci < 0 || ci >= chunkCount) throw new IOException("bad dz chunk");
            byte[] comp = new byte[chunkSizes[ci]];
            dictRaf.seek(chunkFileOffsets[ci]);
            dictRaf.readFully(comp);
            byte[] plain = inflateChunk(comp);
            if (inChunk >= plain.length) throw new IOException("bad dz offset");
            int take = Math.min(size - outPos, plain.length - inChunk);
            System.arraycopy(plain, inChunk, out, outPos, take);
            outPos += take;
            pos += take;
        }
        return out;
    }

    private void parseDictZipHeader() throws IOException {
        dictRaf.seek(0);
        byte[] h = new byte[12];
        dictRaf.readFully(h);
        if ((h[0] & 0xff) != 0x1f || (h[1] & 0xff) != 0x8b || (h[2] & 0xff) != 8) {
            throw new IOException("not a gzip file");
        }
        int flg = h[3] & 0xff;
        if ((flg & 0x04) == 0) throw new IOException("no dictzip extra field");
        int xlen = le16(h, 10);
        byte[] extra = new byte[xlen];
        dictRaf.readFully(extra);
        int p = 0;
        boolean found = false;
        while (p + 4 <= xlen) {
            int si1 = extra[p] & 0xff;
            int si2 = extra[p + 1] & 0xff;
            int slen = le16(extra, p + 2);
            p += 4;
            if (p + slen > xlen) break;
            if (si1 == 'R' && si2 == 'A') {
                if (slen < 6) throw new IOException("bad RA subfield");
                int ver = le16(extra, p);
                if (ver != 1) throw new IOException("bad RA version");
                chunkLen = le16(extra, p + 2);
                chunkCount = le16(extra, p + 4);
                if (chunkLen == 0 || chunkCount == 0 || slen != 6 + chunkCount * 2) {
                    throw new IOException("bad RA sizes");
                }
                chunkSizes = new int[chunkCount];
                for (int i = 0; i < chunkCount; i++) chunkSizes[i] = le16(extra, p + 6 + i * 2);
                found = true;
                break;
            }
            p += slen;
        }
        if (!found) throw new IOException("no RA subfield in dictzip header");
        long dataStart = 12 + xlen;
        if ((flg & 0x08) != 0) {
            while (dictRaf.read() != 0) {}
            dataStart = dictRaf.getFilePointer();
        }
        if ((flg & 0x10) != 0) {
            while (dictRaf.read() != 0) {}
            dataStart = dictRaf.getFilePointer();
        }
        if ((flg & 0x02) != 0) dataStart += 2;
        chunkFileOffsets = new long[chunkCount];
        long off = dataStart;
        for (int i = 0; i < chunkCount; i++) {
            chunkFileOffsets[i] = off;
            off += chunkSizes[i];
        }
    }

    private byte[] inflateChunk(byte[] comp) throws IOException {
        Inflater inf = new Inflater(true);
        byte[] out = new byte[chunkLen];
        int total = 0;
        try {
            inf.setInput(comp);
            while (total < out.length) {
                int n = inf.inflate(out, total, out.length - total);
                if (n == 0) {
                    if (inf.finished() || inf.needsInput() || inf.needsDictionary()) break;
                }
                total += n;
            }
        } catch (DataFormatException e) {
            throw new IOException("dictzip inflate failed: " + e.getMessage());
        } finally {
            inf.end();
        }
        if (total == 0 && comp.length > 0) throw new IOException("empty dictzip chunk");
        return total == out.length ? out : Arrays.copyOf(out, total);
    }

    // ---- Article decoding ----

    private String decodeArticle(byte[] data) {
        List<String> parts = new ArrayList<String>();
        String seq = sameTypeSequence;
        if (seq != null && !seq.isEmpty()) {
            int pos = 0;
            for (int i = 0; i < seq.length() && pos < data.length; i++) {
                char t = seq.charAt(i);
                boolean last = (i == seq.length() - 1);
                if (isBinaryType(t)) {
                    if (pos + 4 > data.length) break;
                    int len = readIntBE(data, pos);
                    pos += 4;
                    if (len < 0 || pos + len > data.length) break;
                    pos += len;
                    continue;
                }
                byte[] field;
                if (last) {
                    field = Arrays.copyOfRange(data, pos, data.length);
                    pos = data.length;
                } else {
                    int nul = indexOfZero(data, pos);
                    if (nul < 0) {
                        field = Arrays.copyOfRange(data, pos, data.length);
                        pos = data.length;
                    } else {
                        field = Arrays.copyOfRange(data, pos, nul);
                        pos = nul + 1;
                    }
                }
                appendField(parts, t, field);
            }
        } else {
            int pos = 0;
            while (pos < data.length) {
                char t = (char) (data[pos++] & 0xff);
                if (isBinaryType(t)) {
                    if (pos + 4 > data.length) break;
                    int len = readIntBE(data, pos);
                    pos += 4;
                    if (len < 0 || pos + len > data.length) break;
                    pos += len;
                    continue;
                }
                int nul = indexOfZero(data, pos);
                byte[] field;
                if (nul < 0) {
                    field = Arrays.copyOfRange(data, pos, data.length);
                    pos = data.length;
                } else {
                    field = Arrays.copyOfRange(data, pos, nul);
                    pos = nul + 1;
                }
                appendField(parts, t, field);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < parts.size(); i++) {
            if (i > 0) sb.append('\n');
            sb.append(parts.get(i));
        }
        return sb.toString();
    }

    private static boolean isBinaryType(char t) {
        return t == 'W' || t == 'P' || t == 'X' || t == 'r';
    }

    private static void appendField(List<String> parts, char t, byte[] field) {
        String raw = new String(field, UTF8);
        String text;
        switch (t) {
            case 'm':
            case 'l':
            case 'w':
            case 'k':
                text = raw;
                break;
            case 'h':
                text = htmlToText(raw);
                break;
            case 'g':
            case 'x':
                text = markupToText(raw);
                break;
            case 't':
            case 'y':
                text = raw.trim();
                break;
            default:
                return;
        }
        text = cleanText(text);
        if (!text.isEmpty()) parts.add(text);
    }

    private static String cleanText(String text) {
        String s = text.replace("\r\n", "\n").replace('\r', '\n');
        s = s.replaceAll("[ \\t]+\\n", "\n");
        s = s.replaceAll("\\n{3,}", "\n\n");
        return s.trim();
    }

    private static String htmlToText(String raw) {
        String s = raw;
        s = s.replaceAll("(?i)<br\\s*/?>", "\n");
        s = s.replaceAll("(?i)</p\\s*>", "\n\n");
        s = s.replaceAll("(?i)</div\\s*>", "\n");
        s = s.replaceAll("(?i)</li\\s*>", "\n");
        s = s.replaceAll("(?i)<li[^>]*>", "\n- ");
        s = s.replaceAll("(?i)</tr\\s*>", "\n");
        s = s.replaceAll("(?i)</t[dh]\\s*>", "  ");
        s = s.replaceAll("(?is)<[^>]*>", "");
        return decodeEntities(s);
    }

    private static String markupToText(String raw) {
        String s = raw;
        s = s.replaceAll("(?i)<br\\s*/?>", "\n");
        s = s.replaceAll("(?i)</p\\s*>", "\n");
        s = s.replaceAll("(?is)<[^>]*>", "");
        return decodeEntities(s);
    }

    private static final Map<String, String> ENTITIES = new HashMap<String, String>();
    static {
        ENTITIES.put("amp", "&");
        ENTITIES.put("lt", "<");
        ENTITIES.put("gt", ">");
        ENTITIES.put("quot", "\"");
        ENTITIES.put("apos", "'");
        ENTITIES.put("nbsp", " ");
        ENTITIES.put("ndash", "\u2013");
        ENTITIES.put("mdash", "\u2014");
        ENTITIES.put("hellip", "\u2026");
        ENTITIES.put("lsquo", "\u2018");
        ENTITIES.put("rsquo", "\u2019");
        ENTITIES.put("ldquo", "\u201C");
        ENTITIES.put("rdquo", "\u201D");
        ENTITIES.put("copy", "\u00A9");
        ENTITIES.put("reg", "\u00AE");
        ENTITIES.put("deg", "\u00B0");
    }

    private static String decodeEntities(String s) {
        if (s.indexOf('&') < 0) return s;
        StringBuilder out = new StringBuilder(s.length());
        int n = s.length();
        int i = 0;
        while (i < n) {
            char c = s.charAt(i);
            if (c != '&') {
                out.append(c);
                i++;
                continue;
            }
            int semi = s.indexOf(';', i + 1);
            if (semi < 0 || semi - i > 12) {
                out.append(c);
                i++;
                continue;
            }
            String name = s.substring(i + 1, semi);
            String rep = null;
            if (name.startsWith("#x") || name.startsWith("#X")) {
                try { rep = new String(Character.toChars(Integer.parseInt(name.substring(2), 16))); } catch (Throwable ignored) {}
            } else if (name.startsWith("#")) {
                try { rep = new String(Character.toChars(Integer.parseInt(name.substring(1)))); } catch (Throwable ignored) {}
            } else {
                rep = ENTITIES.get(name.toLowerCase(Locale.US));
            }
            if (rep == null) {
                out.append(c);
                i++;
            } else {
                out.append(rep);
                i = semi + 1;
            }
        }
        return out.toString();
    }

    // ---- Small helpers ----

    private static int le16(byte[] b, int off) {
        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8);
    }

    private static int readIntBE(byte[] b, int off) {
        return ((b[off] & 0xff) << 24) | ((b[off + 1] & 0xff) << 16)
                | ((b[off + 2] & 0xff) << 8) | (b[off + 3] & 0xff);
    }

    private static long readLongBE(byte[] b, int off) {
        long hi = readIntBE(b, off) & 0xffffffffL;
        long lo = readIntBE(b, off + 4) & 0xffffffffL;
        return (hi << 32) | lo;
    }

    private static byte[] readAll(InputStream in, int hint) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream(hint > 0 ? Math.min(hint, 1 << 20) : 8192);
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        return out.toByteArray();
    }

    private static void closeQuietly(InputStream in) {
        if (in == null) return;
        try { in.close(); } catch (IOException ignored) {}
    }
}
