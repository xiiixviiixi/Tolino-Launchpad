.class public final Lde/telekom/epub/ui/calc/CalcEngine;
.super Ljava/lang/Object;
.source "CalcEngine.java"


# static fields
.field private static final HUNDRED:Ljava/math/BigDecimal;

.field private static final MAX_DIGITS:I = 0xf

.field private static final MC:Ljava/math/MathContext;


# instance fields
.field private acc:Ljava/math/BigDecimal;

.field private doneExpr:Ljava/lang/String;

.field private doneResult:Ljava/lang/String;

.field private entry:Ljava/lang/String;

.field private error:Z

.field private errorExpr:Ljava/lang/String;

.field private justEvaluated:Z

.field private memory:Ljava/math/BigDecimal;

.field private pending:C

.field private prefix:Ljava/lang/String;

.field private typing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 13
    new-instance v0, Ljava/math/MathContext;

    const/16 v1, 0x10

    sget-object v2, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-direct {v0, v1, v2}, Ljava/math/MathContext;-><init>(ILjava/math/RoundingMode;)V

    sput-object v0, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    .line 15
    new-instance v0, Ljava/math/BigDecimal;

    const-string v1, "100"

    invoke-direct {v0, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/calc/CalcEngine;->HUNDRED:Ljava/math/BigDecimal;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "0"

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 18
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 19
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 20
    iput-char v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 21
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 22
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 23
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 24
    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 25
    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    .line 26
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->errorExpr:Ljava/lang/String;

    .line 27
    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    .line 29
    return-void
.end method

.method private apply(Ljava/math/BigDecimal;Ljava/math/BigDecimal;C)Ljava/math/BigDecimal;
    .registers 6

    .line 297
    const/16 v0, 0x2b

    const/4 v1, 0x0

    if-ne p3, v0, :cond_e

    :try_start_5
    sget-object p3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {p1, p2, p3}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 304
    :catchall_c
    move-exception p1

    goto :goto_36

    .line 298
    :cond_e
    const/16 v0, 0x2d

    if-ne p3, v0, :cond_19

    sget-object p3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {p1, p2, p3}, Ljava/math/BigDecimal;->subtract(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 299
    :cond_19
    const/16 v0, 0x2a

    if-ne p3, v0, :cond_24

    sget-object p3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {p1, p2, p3}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1

    .line 300
    :cond_24
    const/16 v0, 0x2f

    if-ne p3, v0, :cond_37

    .line 301
    invoke-virtual {p2}, Ljava/math/BigDecimal;->signum()I

    move-result p3

    if-nez p3, :cond_2f

    return-object v1

    .line 302
    :cond_2f
    sget-object p3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {p1, p2, p3}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_c

    return-object p1

    .line 305
    :goto_36
    return-object v1

    .line 306
    :cond_37
    nop

    .line 307
    return-object v1
.end method

.method private currentValue()Ljava/math/BigDecimal;
    .registers 2

    .line 289
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_7

    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object v0

    .line 290
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 291
    :cond_12
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v0, :cond_17

    return-object v0

    .line 292
    :cond_17
    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object v0
.end method

.method private static digitCount(Ljava/lang/String;)I
    .registers 5

    .line 332
    nop

    .line 333
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_1a

    .line 334
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 335
    const/16 v3, 0x30

    if-lt v2, v3, :cond_17

    const/16 v3, 0x39

    if-gt v2, v3, :cond_17

    add-int/lit8 v1, v1, 0x1

    .line 333
    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 337
    :cond_1a
    return v1
.end method

.method private fail(Ljava/lang/String;)V
    .registers 3

    .line 311
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    .line 312
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->errorExpr:Ljava/lang/String;

    .line 313
    const-string p1, "0"

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 314
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 315
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 316
    iput-char p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 317
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 318
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 319
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 320
    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 321
    return-void
.end method

.method static format(Ljava/math/BigDecimal;)Ljava/lang/String;
    .registers 3

    .line 353
    const-string v0, "0"

    if-nez p0, :cond_5

    return-object v0

    .line 354
    :cond_5
    invoke-virtual {p0}, Ljava/math/BigDecimal;->signum()I

    move-result v1

    if-nez v1, :cond_c

    return-object v0

    .line 356
    :cond_c
    :try_start_c
    invoke-virtual {p0}, Ljava/math/BigDecimal;->stripTrailingZeros()Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_15

    return-object p0

    .line 357
    :catchall_15
    move-exception v0

    .line 358
    invoke-virtual {p0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parse(Ljava/lang/String;)Ljava/math/BigDecimal;
    .registers 3

    .line 341
    if-nez p0, :cond_5

    sget-object p0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p0

    .line 342
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 343
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 344
    :cond_1c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_35

    .line 346
    :cond_2b
    :try_start_2b
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_31

    return-object v0

    .line 347
    :catchall_31
    move-exception p0

    .line 348
    sget-object p0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p0

    .line 344
    :cond_35
    :goto_35
    sget-object p0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    return-object p0
.end method

.method private static sym(C)Ljava/lang/String;
    .registers 2

    .line 325
    const/16 v0, 0x2a

    if-ne p0, v0, :cond_7

    const-string p0, "\u00d7"

    return-object p0

    .line 326
    :cond_7
    const/16 v0, 0x2f

    if-ne p0, v0, :cond_e

    const-string p0, "\u00f7"

    return-object p0

    .line 327
    :cond_e
    const/16 v0, 0x2d

    if-ne p0, v0, :cond_15

    const-string p0, "\u2212"

    return-object p0

    .line 328
    :cond_15
    const-string p0, "+"

    return-object p0
.end method


# virtual methods
.method public backspace()V
    .registers 5

    .line 104
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-nez v0, :cond_4a

    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_9

    goto :goto_4a

    .line 108
    :cond_9
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1b

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-nez v0, :cond_13

    return-void

    .line 110
    :cond_13
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 111
    iput-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 113
    :cond_1b
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_31

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 116
    :cond_31
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 117
    :cond_43
    const-string v0, "0"

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 118
    iput-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 120
    :cond_49
    return-void

    .line 105
    :cond_4a
    :goto_4a
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 106
    return-void
.end method

.method public clear()V
    .registers 3

    .line 62
    const-string v0, "0"

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 64
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 65
    iput-char v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 66
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 67
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 68
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 69
    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 70
    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    .line 71
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->errorExpr:Ljava/lang/String;

    .line 72
    return-void
.end method

.method public displayText()Ljava/lang/String;
    .registers 2

    .line 32
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_7

    const-string v0, "Error"

    return-object v0

    .line 33
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_16

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    goto :goto_1c

    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    :goto_1c
    return-object v0

    .line 34
    :cond_1d
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    return-object v0

    .line 35
    :cond_24
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v0, :cond_2d

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 36
    :cond_2d
    const-string v0, "0"

    return-object v0
.end method

.method public equalsOp()Ljava/lang/String;
    .registers 8

    .line 217
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    .line 218
    :cond_6
    iget-char v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v0, :cond_5a

    .line 219
    iget-boolean v4, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v4, :cond_1a

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 220
    :cond_1a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 221
    iget-object v5, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    iget-char v6, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    invoke-direct {p0, v5, v0, v6}, Lde/telekom/epub/ui/calc/CalcEngine;->apply(Ljava/math/BigDecimal;Ljava/math/BigDecimal;C)Ljava/math/BigDecimal;

    move-result-object v0

    .line 222
    if-nez v0, :cond_3f

    .line 223
    invoke-direct {p0, v4}, Lde/telekom/epub/ui/calc/CalcEngine;->fail(Ljava/lang/String;)V

    .line 224
    return-object v1

    .line 226
    :cond_3f
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 227
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 228
    iput-boolean v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 229
    iput-char v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 230
    const-string v1, ""

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 231
    iput-object v4, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 232
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 233
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 234
    iput-boolean v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    .line 235
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->errorExpr:Ljava/lang/String;

    .line 236
    return-object v4

    .line 238
    :cond_5a
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_5f

    return-object v1

    .line 239
    :cond_5f
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v0, :cond_7a

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 241
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 242
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 243
    iput-boolean v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 244
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 245
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 246
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    goto :goto_8b

    .line 247
    :cond_7a
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v0, :cond_8b

    .line 248
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 249
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 250
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 251
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    goto :goto_8c

    .line 247
    :cond_8b
    :goto_8b
    nop

    .line 253
    :goto_8c
    return-object v1
.end method

.method public expressionText()Ljava/lang/String;
    .registers 3

    .line 40
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->errorExpr:Ljava/lang/String;

    return-object v0

    .line 41
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    return-object v0

    .line 42
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v1, :cond_20

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    goto :goto_22

    :cond_20
    const-string v1, ""

    :goto_22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasMemory()Z
    .registers 2

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/math/BigDecimal;->signum()I

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public inputDigit(I)V
    .registers 4

    .line 75
    if-ltz p1, :cond_6d

    const/16 v0, 0x9

    if-le p1, v0, :cond_7

    goto :goto_6d

    .line 76
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_12

    :cond_f
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 77
    :cond_12
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    const-string v1, "0"

    if-nez v0, :cond_1d

    .line 78
    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 81
    :cond_1d
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 82
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 83
    return-void

    .line 85
    :cond_2c
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    const-string v1, "-0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 87
    return-void

    .line 89
    :cond_4c
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->digitCount(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xf

    if-lt v0, v1, :cond_57

    return-void

    .line 90
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 91
    return-void

    .line 75
    :cond_6d
    :goto_6d
    return-void
.end method

.method public inputDot()V
    .registers 3

    .line 94
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v0, :cond_b

    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 95
    :cond_b
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-nez v0, :cond_16

    .line 96
    const-string v0, "0"

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 97
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 99
    :cond_16
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_21

    return-void

    .line 100
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 101
    return-void
.end method

.method public isError()Z
    .registers 2

    .line 54
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    return v0
.end method

.method public loadHistoryResult(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 278
    invoke-static {p2}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object p2

    .line 279
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 280
    iput-object p2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 281
    invoke-static {p2}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 282
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 283
    if-nez p1, :cond_16

    const-string p1, ""

    :cond_16
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 284
    iput-object p2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 285
    const/4 p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 286
    return-void
.end method

.method public memory()Ljava/math/BigDecimal;
    .registers 2

    .line 46
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    if-nez v0, :cond_6

    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    :cond_6
    return-object v0
.end method

.method public memoryAdd()V
    .registers 4

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->currentValue()Ljava/math/BigDecimal;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {v0, v1, v2}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    .line 262
    return-void
.end method

.method public memoryClear()V
    .registers 2

    .line 257
    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    .line 258
    return-void
.end method

.method public memoryRecall()V
    .registers 2

    .line 269
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 270
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 271
    const/4 v0, 0x1

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 272
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 273
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 274
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 275
    return-void
.end method

.method public memorySub()V
    .registers 4

    .line 265
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    invoke-direct {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->currentValue()Ljava/math/BigDecimal;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {v0, v1, v2}, Ljava/math/BigDecimal;->subtract(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    .line 266
    return-void
.end method

.method public operator(C)V
    .registers 9

    .line 169
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_5

    return-void

    .line 170
    :cond_5
    const/16 v0, 0x2b

    if-eq p1, v0, :cond_16

    const/16 v0, 0x2d

    if-eq p1, v0, :cond_16

    const/16 v0, 0x2a

    if-eq p1, v0, :cond_16

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_16

    return-void

    .line 172
    :cond_16
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-eqz v0, :cond_21

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object v0

    goto :goto_28

    .line 174
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v0, :cond_26

    .line 175
    goto :goto_28

    .line 177
    :cond_26
    sget-object v0, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    .line 179
    :goto_28
    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    const/4 v2, 0x0

    const-string v3, ""

    const-string v4, " "

    if-nez v1, :cond_93

    iget-char v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    if-eqz v1, :cond_93

    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-nez v1, :cond_93

    .line 181
    iput-char p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 182
    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v5, 0x2

    if-lt v1, v5, :cond_6b

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v1, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    goto :goto_8e

    .line 185
    :cond_6b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 187
    :goto_8e
    iput-object v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 188
    iput-object v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 189
    return-void

    .line 191
    :cond_93
    iget-char v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    if-eqz v1, :cond_fb

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v1, :cond_fb

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 193
    iget-object v5, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    iget-char v6, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    invoke-direct {p0, v5, v0, v6}, Lde/telekom/epub/ui/calc/CalcEngine;->apply(Ljava/math/BigDecimal;Ljava/math/BigDecimal;C)Ljava/math/BigDecimal;

    move-result-object v0

    .line 194
    if-nez v0, :cond_d9

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/calc/CalcEngine;->fail(Ljava/lang/String;)V

    .line 196
    return-void

    .line 198
    :cond_d9
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 200
    goto :goto_148

    :cond_fb
    iget-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    if-eqz v1, :cond_123

    .line 201
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    goto :goto_148

    .line 204
    :cond_123
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/ui/calc/CalcEngine;->sym(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->prefix:Ljava/lang/String;

    .line 207
    :goto_148
    iput-char p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    .line 208
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 209
    const-string p1, "0"

    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 210
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 211
    iput-object v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 212
    iput-object v3, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 213
    return-void
.end method

.method public percent()V
    .registers 5

    .line 146
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_5

    return-void

    .line 147
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_29

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_15

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    goto :goto_1b

    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    :goto_1b
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 149
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 150
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 151
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 152
    iput-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    goto :goto_3c

    .line 153
    :cond_29
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-nez v0, :cond_3c

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-nez v0, :cond_34

    const-string v0, "0"

    goto :goto_38

    :cond_34
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    :goto_38
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 155
    iput-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 157
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->parse(Ljava/lang/String;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 159
    iget-char v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->pending:C

    const/16 v3, 0x2b

    if-eq v2, v3, :cond_4c

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_5d

    :cond_4c
    iget-object v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-eqz v2, :cond_5d

    .line 160
    sget-object v3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {v2, v0, v3}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/ui/calc/CalcEngine;->HUNDRED:Ljava/math/BigDecimal;

    invoke-virtual {v0, v2, v3}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object v0

    goto :goto_65

    .line 162
    :cond_5d
    sget-object v2, Lde/telekom/epub/ui/calc/CalcEngine;->HUNDRED:Ljava/math/BigDecimal;

    sget-object v3, Lde/telekom/epub/ui/calc/CalcEngine;->MC:Ljava/math/MathContext;

    invoke-virtual {v0, v2, v3}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 164
    :goto_65
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 165
    iput-boolean v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 166
    return-void
.end method

.method public setMemory(Ljava/math/BigDecimal;)V
    .registers 2

    .line 58
    if-nez p1, :cond_4

    sget-object p1, Ljava/math/BigDecimal;->ZERO:Ljava/math/BigDecimal;

    :cond_4
    iput-object p1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->memory:Ljava/math/BigDecimal;

    .line 59
    return-void
.end method

.method public toggleSign()V
    .registers 5

    .line 123
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->error:Z

    if-eqz v0, :cond_8

    .line 124
    invoke-virtual {p0}, Lde/telekom/epub/ui/calc/CalcEngine;->clear()V

    .line 125
    return-void

    .line 127
    :cond_8
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    const-string v1, "0"

    const/4 v2, 0x1

    if-eqz v0, :cond_2e

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1a

    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    goto :goto_20

    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    :goto_20
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->justEvaluated:Z

    .line 130
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneExpr:Ljava/lang/String;

    .line 131
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->doneResult:Ljava/lang/String;

    .line 132
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    goto :goto_40

    .line 133
    :cond_2e
    iget-boolean v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    if-nez v0, :cond_40

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->acc:Ljava/math/BigDecimal;

    if-nez v0, :cond_38

    move-object v0, v1

    goto :goto_3c

    :cond_38
    invoke-static {v0}, Lde/telekom/epub/ui/calc/CalcEngine;->format(Ljava/math/BigDecimal;)Ljava/lang/String;

    move-result-object v0

    :goto_3c
    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 135
    iput-boolean v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->typing:Z

    .line 137
    :cond_40
    :goto_40
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    const-string v3, "-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    goto :goto_68

    .line 140
    :cond_53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 142
    :goto_68
    iget-object v0, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    iput-object v1, p0, Lde/telekom/epub/ui/calc/CalcEngine;->entry:Ljava/lang/String;

    .line 143
    :cond_72
    return-void
.end method
