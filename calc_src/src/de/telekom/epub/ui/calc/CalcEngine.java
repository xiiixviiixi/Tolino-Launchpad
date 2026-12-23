package de.telekom.epub.ui.calc;

import java.math.BigDecimal;
import java.math.MathContext;
import java.math.RoundingMode;

/**
 * Exact BigDecimal calculator engine. Immediate left-to-right evaluation with
 * chaining, percent handling and memory. Display uses plain strings so the UI
 * can render with crisp E-Ink fonts.
 */
public final class CalcEngine {
    private static final MathContext MC = new MathContext(16, RoundingMode.HALF_UP);
    private static final int MAX_DIGITS = 15;
    private static final BigDecimal HUNDRED = new BigDecimal("100");

    private String entry = "0";
    private boolean typing = false;
    private BigDecimal acc = null;
    private char pending = 0;
    private String prefix = "";
    private String doneExpr = "";
    private String doneResult = "";
    private boolean justEvaluated = false;
    private boolean error = false;
    private String errorExpr = "";
    private BigDecimal memory = BigDecimal.ZERO;

    public CalcEngine() {}

    public String displayText() {
        if (error) return "Error";
        if (justEvaluated) return doneResult.length() > 0 ? doneResult : format(acc);
        if (typing) return entry;
        if (acc != null) return format(acc);
        return "0";
    }

    public String expressionText() {
        if (error) return errorExpr;
        if (justEvaluated) return doneExpr;
        return prefix + (typing ? entry : "");
    }

    public BigDecimal memory() {
        return memory == null ? BigDecimal.ZERO : memory;
    }

    public boolean hasMemory() {
        return memory != null && memory.signum() != 0;
    }

    public boolean isError() {
        return error;
    }

    public void setMemory(BigDecimal value) {
        memory = value == null ? BigDecimal.ZERO : value;
    }

    public void clear() {
        entry = "0";
        typing = false;
        acc = null;
        pending = 0;
        prefix = "";
        doneExpr = "";
        doneResult = "";
        justEvaluated = false;
        error = false;
        errorExpr = "";
    }

    public void inputDigit(int d) {
        if (d < 0 || d > 9) return;
        if (error || justEvaluated) clear();
        if (!typing) {
            entry = "0";
            typing = true;
        }
        if (entry.equals("0")) {
            entry = String.valueOf(d);
            return;
        }
        if (entry.equals("-0")) {
            entry = "-" + d;
            return;
        }
        if (digitCount(entry) >= MAX_DIGITS) return;
        entry = entry + d;
    }

    public void inputDot() {
        if (error || justEvaluated) clear();
        if (!typing) {
            entry = "0";
            typing = true;
        }
        if (entry.indexOf('.') >= 0) return;
        entry = entry + ".";
    }

    public void backspace() {
        if (error || justEvaluated) {
            clear();
            return;
        }
        if (!typing) {
            if (acc == null) return;
            entry = format(acc);
            typing = true;
        }
        if (entry.length() > 0) {
            entry = entry.substring(0, entry.length() - 1);
        }
        if (entry.length() == 0 || entry.equals("-")) {
            entry = "0";
            typing = true;
        }
    }

    public void toggleSign() {
        if (error) {
            clear();
            return;
        }
        if (justEvaluated) {
            entry = doneResult.length() > 0 ? doneResult : format(acc);
            justEvaluated = false;
            doneExpr = "";
            doneResult = "";
            typing = true;
        } else if (!typing) {
            entry = acc == null ? "0" : format(acc);
            typing = true;
        }
        if (entry.startsWith("-")) {
            entry = entry.substring(1);
        } else {
            entry = "-" + entry;
        }
        if (entry.equals("-")) entry = "0";
    }

    public void percent() {
        if (error) return;
        if (justEvaluated) {
            entry = doneResult.length() > 0 ? doneResult : format(acc);
            justEvaluated = false;
            doneExpr = "";
            doneResult = "";
            typing = true;
        } else if (!typing) {
            entry = acc == null ? "0" : format(acc);
            typing = true;
        }
        BigDecimal cur = parse(entry);
        BigDecimal pct;
        if ((pending == '+' || pending == '-') && acc != null) {
            pct = acc.multiply(cur, MC).divide(HUNDRED, MC);
        } else {
            pct = cur.divide(HUNDRED, MC);
        }
        entry = format(pct);
        typing = true;
    }

    public void operator(char op) {
        if (error) return;
        if (op != '+' && op != '-' && op != '*' && op != '/') return;
        BigDecimal cur;
        if (typing) {
            cur = parse(entry);
        } else if (acc != null) {
            cur = acc;
        } else {
            cur = BigDecimal.ZERO;
        }
        if (!typing && pending != 0 && !justEvaluated) {
            // Replace the pending operator.
            pending = op;
            if (prefix.length() >= 2) {
                prefix = prefix.substring(0, prefix.length() - 2) + sym(op) + " ";
            } else {
                prefix = format(cur) + " " + sym(op) + " ";
            }
            doneExpr = "";
            doneResult = "";
            return;
        }
        if (pending != 0 && acc != null) {
            String exprSoFar = prefix + format(cur);
            BigDecimal res = apply(acc, cur, pending);
            if (res == null) {
                fail(exprSoFar + " " + sym(op));
                return;
            }
            acc = res;
            prefix = exprSoFar + " " + sym(op) + " ";
        } else if (justEvaluated) {
            acc = cur;
            prefix = doneExpr + " " + sym(op) + " ";
        } else {
            acc = cur;
            prefix = format(cur) + " " + sym(op) + " ";
        }
        pending = op;
        typing = false;
        entry = "0";
        justEvaluated = false;
        doneExpr = "";
        doneResult = "";
    }

    /** Evaluates the pending operation. Returns the full expression for history, or null. */
    public String equalsOp() {
        if (error) return null;
        if (pending != 0 && acc != null) {
            BigDecimal cur = typing ? parse(entry) : acc;
            String expr = prefix + format(cur);
            BigDecimal res = apply(acc, cur, pending);
            if (res == null) {
                fail(expr);
                return null;
            }
            acc = res;
            entry = format(res);
            typing = false;
            pending = 0;
            prefix = "";
            doneExpr = expr;
            doneResult = entry;
            justEvaluated = true;
            error = false;
            errorExpr = "";
            return expr;
        }
        if (justEvaluated) return null;
        if (typing) {
            BigDecimal cur = parse(entry);
            acc = cur;
            entry = format(cur);
            typing = false;
            doneExpr = entry;
            doneResult = entry;
            justEvaluated = true;
        } else if (acc != null) {
            entry = format(acc);
            doneExpr = entry;
            doneResult = entry;
            justEvaluated = true;
        }
        return null;
    }

    public void memoryClear() {
        memory = BigDecimal.ZERO;
    }

    public void memoryAdd() {
        memory = memory.add(currentValue(), MC);
    }

    public void memorySub() {
        memory = memory.subtract(currentValue(), MC);
    }

    public void memoryRecall() {
        if (error) clear();
        entry = format(memory);
        typing = true;
        justEvaluated = false;
        doneExpr = "";
        doneResult = "";
    }

    public void loadHistoryResult(String expr, String result) {
        BigDecimal v = parse(result);
        clear();
        acc = v;
        entry = format(v);
        typing = false;
        doneExpr = expr == null ? "" : expr;
        doneResult = entry;
        justEvaluated = true;
    }

    private BigDecimal currentValue() {
        if (error) return BigDecimal.ZERO;
        if (typing) return parse(entry);
        if (acc != null) return acc;
        return BigDecimal.ZERO;
    }

    private BigDecimal apply(BigDecimal a, BigDecimal b, char op) {
        try {
            if (op == '+') return a.add(b, MC);
            if (op == '-') return a.subtract(b, MC);
            if (op == '*') return a.multiply(b, MC);
            if (op == '/') {
                if (b.signum() == 0) return null;
                return a.divide(b, MC);
            }
        } catch (Throwable t) {
            return null;
        }
        return null;
    }

    private void fail(String expr) {
        error = true;
        errorExpr = expr;
        entry = "0";
        typing = false;
        acc = null;
        pending = 0;
        prefix = "";
        doneExpr = "";
        doneResult = "";
        justEvaluated = false;
    }

    /** Display symbol for an internal operator: × ÷ − +. */
    private static String sym(char op) {
        if (op == '*') return "\u00D7";
        if (op == '/') return "\u00F7";
        if (op == '-') return "\u2212";
        return "+";
    }

    private static int digitCount(String s) {
        int n = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') n++;
        }
        return n;
    }

    private static BigDecimal parse(String s) {
        if (s == null) return BigDecimal.ZERO;
        String t = s.trim();
        if (t.endsWith(".")) t = t.substring(0, t.length() - 1);
        if (t.length() == 0 || t.equals("-")) return BigDecimal.ZERO;
        try {
            return new BigDecimal(t);
        } catch (Throwable e) {
            return BigDecimal.ZERO;
        }
    }

    static String format(BigDecimal v) {
        if (v == null) return "0";
        if (v.signum() == 0) return "0";
        try {
            return v.stripTrailingZeros().toPlainString();
        } catch (Throwable t) {
            return v.toPlainString();
        }
    }
}
