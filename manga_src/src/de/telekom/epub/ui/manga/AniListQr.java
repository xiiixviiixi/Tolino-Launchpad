package de.telekom.epub.ui.manga;

import android.graphics.Bitmap;

import java.io.ByteArrayOutputStream;

/**
 * Small QR Code encoder for the one-time AniList login address.
 *
 * Uses byte mode, error correction level M, QR version 3 (29x29 modules).
 * That holds up to 42 bytes; the local login URL is at most 39 bytes.
 */
final class AniListQr {
    private static final int VERSION = 3;
    private static final int SIZE = 29;
    private static final int DATA_CODEWORDS = 44;
    private static final int ECC_CODEWORDS = 26;
    private static final int MAX_DATA_BYTES = 42;
    private static final int ALIGNMENT_CENTER = 22;

    private static final int[] GF_EXP = new int[512];
    private static final int[] GF_LOG = new int[256];

    static {
        int x = 1;
        for (int i = 0; i < 255; i++) {
            GF_EXP[i] = x;
            GF_LOG[x] = i;
            x <<= 1;
            if ((x & 0x100) != 0) x ^= 0x11D;
        }
        for (int i = 255; i < GF_EXP.length; i++) {
            GF_EXP[i] = GF_EXP[i - 255];
        }
    }

    private AniListQr() {
    }

    /** Returns true for dark modules, indexed [y][x]. */
    static boolean[][] encode(String text) {
        byte[] bytes;
        try {
            bytes = text == null ? new byte[0] : text.getBytes("UTF-8");
        } catch (Throwable t) {
            bytes = new byte[0];
        }
        if (bytes.length == 0) throw new IllegalArgumentException("empty QR text");
        if (bytes.length > MAX_DATA_BYTES) throw new IllegalArgumentException("QR text too long");

        byte[] data = buildDataCodewords(bytes);
        byte[] ecc = reedSolomon(data, ECC_CODEWORDS);
        byte[] all = new byte[data.length + ecc.length];
        System.arraycopy(data, 0, all, 0, data.length);
        System.arraycopy(ecc, 0, all, data.length, ecc.length);

        boolean[][] base = new boolean[SIZE][SIZE];
        boolean[][] isFunction = new boolean[SIZE][SIZE];
        drawFunctionPatterns(base, isFunction);
        drawFormatBits(base, isFunction, 0);

        boolean[][] best = null;
        int bestPenalty = Integer.MAX_VALUE;
        for (int mask = 0; mask < 8; mask++) {
            boolean[][] modules = copy(base);
            placeData(modules, isFunction, all, mask);
            drawFormatBits(modules, isFunction, mask);
            int penalty = penalty(modules);
            if (penalty < bestPenalty) {
                bestPenalty = penalty;
                best = modules;
            }
        }
        return best;
    }

    /** Renders the QR code as a black-on-white bitmap with a 4-module quiet zone. */
    static Bitmap render(String text, int modulePixels) {
        int scale = Math.max(2, modulePixels);
        boolean[][] modules = encode(text);
        int quiet = 4;
        int count = SIZE + quiet * 2;
        int pixels = count * scale;
        int[] colors = new int[pixels * pixels];
        for (int y = 0; y < pixels; y++) {
            int my = y / scale - quiet;
            for (int x = 0; x < pixels; x++) {
                int mx = x / scale - quiet;
                boolean dark = my >= 0 && my < SIZE && mx >= 0 && mx < SIZE
                        && modules[my][mx];
                colors[y * pixels + x] = dark ? 0xFF000000 : 0xFFFFFFFF;
            }
        }
        Bitmap bitmap = Bitmap.createBitmap(pixels, pixels, Bitmap.Config.ARGB_8888);
        bitmap.setPixels(colors, 0, pixels, 0, 0, pixels, pixels);
        return bitmap;
    }

    private static byte[] buildDataCodewords(byte[] bytes) {
        int capacityBits = DATA_CODEWORDS * 8;
        BitBuffer bits = new BitBuffer();
        bits.append(0x4, 4); // byte mode
        bits.append(bytes.length, 8); // versions 1 to 9 use an 8-bit length
        for (int i = 0; i < bytes.length; i++) bits.append(bytes[i] & 0xFF, 8);

        int remaining = capacityBits - bits.length();
        if (remaining > 0) bits.append(0, Math.min(4, remaining));
        while ((bits.length() & 7) != 0) bits.append(0, 1);

        byte[] out = new byte[DATA_CODEWORDS];
        byte[] raw = bits.toByteArray();
        System.arraycopy(raw, 0, out, 0, raw.length);
        int pad = 0xEC;
        for (int i = raw.length; i < DATA_CODEWORDS; i++) {
            out[i] = (byte) pad;
            pad = pad == 0xEC ? 0x11 : 0xEC;
        }
        return out;
    }

    private static byte[] reedSolomon(byte[] data, int eccLength) {
        int[] generator = new int[] {1};
        for (int i = 0; i < eccLength; i++) {
            int root = GF_EXP[i];
            int[] next = new int[generator.length + 1];
            for (int j = 0; j < generator.length; j++) {
                next[j] ^= generator[j];
                next[j + 1] ^= gfMultiply(generator[j], root);
            }
            generator = next;
        }
        int[] remainder = new int[data.length + eccLength];
        for (int i = 0; i < data.length; i++) remainder[i] = data[i] & 0xFF;
        for (int i = 0; i < data.length; i++) {
            int factor = remainder[i];
            if (factor == 0) continue;
            for (int j = 1; j < generator.length; j++) {
                remainder[i + j] ^= gfMultiply(generator[j], factor);
            }
        }
        byte[] ecc = new byte[eccLength];
        for (int i = 0; i < eccLength; i++) {
            ecc[i] = (byte) remainder[data.length + i];
        }
        return ecc;
    }

    private static int gfMultiply(int a, int b) {
        if (a == 0 || b == 0) return 0;
        return GF_EXP[GF_LOG[a] + GF_LOG[b]];
    }

    private static void drawFunctionPatterns(boolean[][] modules, boolean[][] isFunction) {
        for (int i = 0; i < SIZE; i++) {
            setFunction(modules, isFunction, 6, i, (i & 1) == 0);
            setFunction(modules, isFunction, i, 6, (i & 1) == 0);
        }
        drawFinder(modules, isFunction, 3, 3);
        drawFinder(modules, isFunction, SIZE - 4, 3);
        drawFinder(modules, isFunction, 3, SIZE - 4);
        drawAlignment(modules, isFunction, ALIGNMENT_CENTER, ALIGNMENT_CENTER);
    }

    private static void drawFinder(boolean[][] modules, boolean[][] isFunction,
            int cx, int cy) {
        for (int dy = -4; dy <= 4; dy++) {
            for (int dx = -4; dx <= 4; dx++) {
                int dist = Math.max(Math.abs(dx), Math.abs(dy));
                int x = cx + dx;
                int y = cy + dy;
                if (x >= 0 && x < SIZE && y >= 0 && y < SIZE) {
                    setFunction(modules, isFunction, x, y, dist != 2 && dist != 4);
                }
            }
        }
    }

    private static void drawAlignment(boolean[][] modules, boolean[][] isFunction,
            int cx, int cy) {
        for (int dy = -2; dy <= 2; dy++) {
            for (int dx = -2; dx <= 2; dx++) {
                int dist = Math.max(Math.abs(dx), Math.abs(dy));
                setFunction(modules, isFunction, cx + dx, cy + dy, dist != 1);
            }
        }
    }

    private static void drawFormatBits(boolean[][] modules, boolean[][] isFunction, int mask) {
        int data = mask; // Error correction level M has format bits 00.
        int rem = data;
        for (int i = 0; i < 10; i++) {
            rem = (rem << 1) ^ ((rem >>> 9) * 0x537);
        }
        int bits = ((data << 10) | rem) ^ 0x5412;

        for (int i = 0; i <= 5; i++) setFunction(modules, isFunction, 8, i, bit(bits, i));
        setFunction(modules, isFunction, 8, 7, bit(bits, 6));
        setFunction(modules, isFunction, 8, 8, bit(bits, 7));
        setFunction(modules, isFunction, 7, 8, bit(bits, 8));
        for (int i = 9; i < 15; i++) {
            setFunction(modules, isFunction, 14 - i, 8, bit(bits, i));
        }

        for (int i = 0; i < 8; i++) {
            setFunction(modules, isFunction, SIZE - 1 - i, 8, bit(bits, i));
        }
        for (int i = 8; i < 15; i++) {
            setFunction(modules, isFunction, 8, SIZE - 15 + i, bit(bits, i));
        }
        setFunction(modules, isFunction, 8, SIZE - 8, true); // always dark
    }

    private static void placeData(boolean[][] modules, boolean[][] isFunction,
            byte[] codewords, int mask) {
        int bitIndex = 0;
        int totalBits = codewords.length * 8;
        for (int right = SIZE - 1; right >= 1; right -= 2) {
            if (right == 6) right = 5;
            boolean upward = ((right + 1) & 2) == 0;
            for (int vert = 0; vert < SIZE; vert++) {
                int y = upward ? SIZE - 1 - vert : vert;
                for (int j = 0; j < 2; j++) {
                    int x = right - j;
                    if (isFunction[y][x]) continue;
                    boolean dark = false;
                    if (bitIndex < totalBits) {
                        dark = bit(codewords[bitIndex >>> 3], 7 - (bitIndex & 7));
                        bitIndex++;
                    }
                    if (maskCondition(mask, x, y)) dark = !dark;
                    modules[y][x] = dark;
                }
            }
        }
    }

    private static boolean maskCondition(int mask, int x, int y) {
        switch (mask) {
            case 0: return ((x + y) & 1) == 0;
            case 1: return (y & 1) == 0;
            case 2: return x % 3 == 0;
            case 3: return (x + y) % 3 == 0;
            case 4: return ((x / 3) + (y / 2)) % 2 == 0;
            case 5: return (x * y) % 2 + (x * y) % 3 == 0;
            case 6: return ((x * y) % 2 + (x * y) % 3) % 2 == 0;
            case 7: return (((x + y) % 2) + (x * y) % 3) % 2 == 0;
            default: return false;
        }
    }

    private static int penalty(boolean[][] modules) {
        int result = 0;
        // Rule 1: runs of five or more same-color modules in rows and columns.
        for (int y = 0; y < SIZE; y++) {
            int run = 1;
            for (int x = 1; x < SIZE; x++) {
                if (modules[y][x] == modules[y][x - 1]) {
                    run++;
                } else {
                    if (run >= 5) result += 3 + run - 5;
                    run = 1;
                }
            }
            if (run >= 5) result += 3 + run - 5;
        }
        for (int x = 0; x < SIZE; x++) {
            int run = 1;
            for (int y = 1; y < SIZE; y++) {
                if (modules[y][x] == modules[y - 1][x]) {
                    run++;
                } else {
                    if (run >= 5) result += 3 + run - 5;
                    run = 1;
                }
            }
            if (run >= 5) result += 3 + run - 5;
        }
        // Rule 2: 2x2 blocks of the same color.
        for (int y = 0; y < SIZE - 1; y++) {
            for (int x = 0; x < SIZE - 1; x++) {
                boolean c = modules[y][x];
                if (c == modules[y][x + 1] && c == modules[y + 1][x]
                        && c == modules[y + 1][x + 1]) {
                    result += 3;
                }
            }
        }
        // Rule 3: finder-like patterns.
        for (int y = 0; y < SIZE; y++) {
            for (int x = 0; x <= SIZE - 11; x++) {
                if (matchesFinderRow(modules, y, x)) result += 40;
            }
        }
        for (int x = 0; x < SIZE; x++) {
            for (int y = 0; y <= SIZE - 11; y++) {
                if (matchesFinderColumn(modules, x, y)) result += 40;
            }
        }
        // Rule 4: dark/light balance.
        int dark = 0;
        for (int y = 0; y < SIZE; y++) {
            for (int x = 0; x < SIZE; x++) {
                if (modules[y][x]) dark++;
            }
        }
        int total = SIZE * SIZE;
        result += (Math.abs(dark * 20 - total * 10) / total) * 10;
        return result;
    }

    private static boolean matchesFinderRow(boolean[][] m, int y, int x) {
        boolean a = !m[y][x] && !m[y][x + 1] && !m[y][x + 2] && !m[y][x + 3]
                && m[y][x + 4] && !m[y][x + 5] && m[y][x + 6] && m[y][x + 7]
                && m[y][x + 8] && !m[y][x + 9] && m[y][x + 10];
        boolean b = m[y][x] && !m[y][x + 1] && m[y][x + 2] && m[y][x + 3]
                && m[y][x + 4] && !m[y][x + 5] && m[y][x + 6] && !m[y][x + 7]
                && !m[y][x + 8] && !m[y][x + 9] && !m[y][x + 10];
        return a || b;
    }

    private static boolean matchesFinderColumn(boolean[][] m, int x, int y) {
        boolean a = !m[y][x] && !m[y + 1][x] && !m[y + 2][x] && !m[y + 3][x]
                && m[y + 4][x] && !m[y + 5][x] && m[y + 6][x] && m[y + 7][x]
                && m[y + 8][x] && !m[y + 9][x] && m[y + 10][x];
        boolean b = m[y][x] && !m[y + 1][x] && m[y + 2][x] && m[y + 3][x]
                && m[y + 4][x] && !m[y + 5][x] && m[y + 6][x] && !m[y + 7][x]
                && !m[y + 8][x] && !m[y + 9][x] && !m[y + 10][x];
        return a || b;
    }

    private static void setFunction(boolean[][] modules, boolean[][] isFunction,
            int x, int y, boolean dark) {
        modules[y][x] = dark;
        isFunction[y][x] = true;
    }

    private static boolean bit(int value, int index) {
        return ((value >>> index) & 1) != 0;
    }

    private static boolean[][] copy(boolean[][] source) {
        boolean[][] out = new boolean[source.length][];
        for (int i = 0; i < source.length; i++) out[i] = source[i].clone();
        return out;
    }

    private static final class BitBuffer {
        private final ByteArrayOutputStream out = new ByteArrayOutputStream();
        private int current = 0;
        private int count = 0;

        void append(int value, int length) {
            for (int i = length - 1; i >= 0; i--) {
                current = (current << 1) | ((value >>> i) & 1);
                count++;
                if (count == 8) {
                    out.write(current);
                    current = 0;
                    count = 0;
                }
            }
        }

        int length() {
            return out.size() * 8 + count;
        }

        byte[] toByteArray() {
            if (count > 0) out.write(current << (8 - count));
            return out.toByteArray();
        }
    }
}
