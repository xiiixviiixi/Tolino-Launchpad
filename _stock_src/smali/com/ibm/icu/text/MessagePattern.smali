.class public final Lcom/ibm/icu/text/MessagePattern;
.super Ljava/lang/Object;
.source "MessagePattern.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Lcom/ibm/icu/util/Freezable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ibm/icu/text/MessagePattern$ArgType;,
        Lcom/ibm/icu/text/MessagePattern$Part;,
        Lcom/ibm/icu/text/MessagePattern$ApostropheMode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;",
        "Lcom/ibm/icu/util/Freezable<",
        "Lcom/ibm/icu/text/MessagePattern;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final ARG_NAME_NOT_NUMBER:I = -0x1

.field public static final ARG_NAME_NOT_VALID:I = -0x2

.field private static final MAX_PREFIX_LENGTH:I = 0x18

.field public static final NO_NUMERIC_VALUE:D = -1.23456789E8

.field private static final argTypes:[Lcom/ibm/icu/text/MessagePattern$ArgType;

.field private static final defaultAposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;


# instance fields
.field private aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

.field private frozen:Z

.field private hasArgNames:Z

.field private hasArgNumbers:Z

.field private msg:Ljava/lang/String;

.field private needsAutoQuoting:Z

.field private numericValues:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private parts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ibm/icu/text/MessagePattern$Part;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "com.ibm.icu.text.MessagePattern.ApostropheMode"

    const-string v1, "DOUBLE_OPTIONAL"

    .line 1639
    invoke-static {v0, v1}, Lcom/ibm/icu/impl/ICUConfig;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->valueOf(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/MessagePattern;->defaultAposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    .line 1643
    invoke-static {}, Lcom/ibm/icu/text/MessagePattern$ArgType;->values()[Lcom/ibm/icu/text/MessagePattern$ArgType;

    move-result-object v0

    sput-object v0, Lcom/ibm/icu/text/MessagePattern;->argTypes:[Lcom/ibm/icu/text/MessagePattern$ArgType;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1632
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    .line 147
    sget-object v0, Lcom/ibm/icu/text/MessagePattern;->defaultAposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    return-void
.end method

.method public constructor <init>(Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V
    .locals 1

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1632
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    .line 157
    iput-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1632
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    .line 172
    sget-object v0, Lcom/ibm/icu/text/MessagePattern;->defaultAposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    .line 173
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->parse(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;

    return-void
.end method

.method static synthetic access$500()[Lcom/ibm/icu/text/MessagePattern$ArgType;
    .locals 1

    .line 78
    sget-object v0, Lcom/ibm/icu/text/MessagePattern;->argTypes:[Lcom/ibm/icu/text/MessagePattern$ArgType;

    return-object v0
.end method

.method private addArgDoublePart(DII)V
    .locals 2

    .line 1582
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1583
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    const/4 v0, 0x0

    goto :goto_0

    .line 1586
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x7fff

    if-gt v0, v1, :cond_1

    .line 1591
    :goto_0
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1592
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_DOUBLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p1, p3, p4, v0}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    return-void

    .line 1588
    :cond_1
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    const-string p2, "Too many numeric values"

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private addLimitPart(ILcom/ibm/icu/text/MessagePattern$Part$Type;III)V
    .locals 1

    .line 1576
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/ibm/icu/text/MessagePattern$Part;->access$402(Lcom/ibm/icu/text/MessagePattern$Part;I)I

    .line 1577
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    return-void
.end method

.method private addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V
    .locals 8

    .line 1572
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    new-instance v7, Lcom/ibm/icu/text/MessagePattern$Part;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/MessagePattern$Part;-><init>(Lcom/ibm/icu/text/MessagePattern$Part$Type;IIILcom/ibm/icu/text/MessagePattern$1;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static appendReducedApostrophes(Ljava/lang/String;IILjava/lang/StringBuilder;)V
    .locals 4

    const/4 v0, -0x1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    const/16 v2, 0x27

    .line 1473
    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ltz v3, :cond_2

    if-lt v3, p2, :cond_0

    goto :goto_2

    :cond_0
    if-ne v3, v1, :cond_1

    .line 1480
    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1485
    :cond_1
    invoke-virtual {p3, p0, p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    move p1, v3

    move v1, p1

    goto :goto_1

    .line 1475
    :cond_2
    :goto_2
    invoke-virtual {p3, p0, p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    return-void
.end method

.method private inMessageFormatPattern(I)Z
    .locals 2

    const/4 v0, 0x0

    if-gtz p1, :cond_0

    .line 1557
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$200(Lcom/ibm/icu/text/MessagePattern$Part;)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object p1

    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne p1, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private inTopLevelChoiceMessage(ILcom/ibm/icu/text/MessagePattern$ArgType;)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 1565
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$200(Lcom/ibm/icu/text/MessagePattern$Part;)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object p1

    sget-object p2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq p1, p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private static isArgTypeChar(I)Z
    .locals 1

    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x41

    if-gt v0, p0, :cond_2

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isChoice(I)Z
    .locals 4

    .line 1521
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x43

    const/16 v2, 0x63

    if-eq p1, v2, :cond_0

    if-ne p1, v0, :cond_5

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x68

    if-eq p1, v1, :cond_1

    const/16 v1, 0x48

    if-ne p1, v1, :cond_5

    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x6f

    if-eq p1, v3, :cond_2

    const/16 v3, 0x4f

    if-ne p1, v3, :cond_5

    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x69

    if-eq p1, v1, :cond_3

    const/16 v1, 0x49

    if-ne p1, v1, :cond_5

    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v2, :cond_4

    if-ne p1, v0, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x65

    if-eq p1, v0, :cond_6

    const/16 v0, 0x45

    if-ne p1, v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private isPlural(I)Z
    .locals 4

    .line 1532
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x70

    if-eq p1, v0, :cond_0

    const/16 v0, 0x50

    if-ne p1, v0, :cond_5

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x4c

    const/16 v2, 0x6c

    if-eq p1, v2, :cond_1

    if-ne p1, v1, :cond_5

    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x75

    if-eq p1, v0, :cond_2

    const/16 v0, 0x55

    if-ne p1, v0, :cond_5

    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x72

    if-eq p1, v3, :cond_3

    const/16 v3, 0x52

    if-ne p1, v3, :cond_5

    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x61

    if-eq p1, v0, :cond_4

    const/16 v0, 0x41

    if-ne p1, v0, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v2, :cond_6

    if-ne p1, v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private isSelect(I)Z
    .locals 4

    .line 1543
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x73

    if-eq p1, v0, :cond_0

    const/16 v0, 0x53

    if-ne p1, v0, :cond_5

    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x45

    const/16 v2, 0x65

    if-eq p1, v2, :cond_1

    if-ne p1, v1, :cond_5

    :cond_1
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_2

    const/16 v0, 0x4c

    if-ne p1, v0, :cond_5

    :cond_2
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v2, :cond_3

    if-ne p1, v1, :cond_5

    :cond_3
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x63

    if-eq p1, v0, :cond_4

    const/16 v0, 0x43

    if-ne p1, v0, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x74

    if-eq p1, v0, :cond_6

    const/16 v0, 0x54

    if-ne p1, v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    goto :goto_1

    :cond_6
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private parseArg(III)I
    .locals 12

    .line 1067
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 1068
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$ArgType;->NONE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    .line 1069
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern$ArgType;->ordinal()I

    move-result v3

    invoke-direct {p0, v1, p1, p2, v3}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    add-int/2addr p1, p2

    .line 1070
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result p1

    .line 1071
    iget-object p2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const-string v1, "\""

    const-string v3, "Unmatched \'{\' braces in message \""

    if-eq p1, p2, :cond_14

    .line 1076
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->skipIdentifier(I)I

    move-result p2

    .line 1077
    invoke-direct {p0, p1, p2}, Lcom/ibm/icu/text/MessagePattern;->parseArgNumber(II)I

    move-result v4

    const/4 v5, 0x0

    const-string v6, "Bad argument syntax: "

    const v7, 0xffff

    const/4 v8, 0x1

    if-ltz v4, :cond_1

    sub-int v9, p2, p1

    if-gt v9, v7, :cond_0

    const/16 v10, 0x7fff

    if-gt v4, v10, :cond_0

    .line 1084
    iput-boolean v8, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNumbers:Z

    .line 1085
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, v10, p1, v9, v4}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    goto :goto_0

    .line 1081
    :cond_0
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Argument number too large: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    const/4 v9, -0x1

    if-ne v4, v9, :cond_13

    sub-int v4, p2, p1

    if-gt v4, v7, :cond_12

    .line 1092
    iput-boolean v8, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNames:Z

    .line 1093
    sget-object v9, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, v9, p1, v4, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1097
    :goto_0
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result p2

    .line 1098
    iget-object v4, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eq p2, v4, :cond_11

    .line 1102
    iget-object v4, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v9, 0x7d

    if-ne v4, v9, :cond_2

    goto/16 :goto_3

    :cond_2
    const/16 v0, 0x2c

    if-ne v4, v0, :cond_10

    add-int/lit8 p2, p2, 0x1

    .line 1109
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result p2

    move v4, p2

    .line 1110
    :goto_1
    iget-object v10, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v4, v10, :cond_3

    iget-object v10, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Lcom/ibm/icu/text/MessagePattern;->isArgTypeChar(I)Z

    move-result v10

    if-eqz v10, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    sub-int v10, v4, p2

    .line 1114
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v4

    .line 1115
    iget-object v11, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-eq v4, v11, :cond_f

    if-eqz v10, :cond_e

    .line 1119
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-eq v1, v0, :cond_4

    if-ne v1, v9, :cond_e

    :cond_4
    if-gt v10, v7, :cond_d

    .line 1126
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$ArgType;->SIMPLE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const/4 v3, 0x6

    if-ne v10, v3, :cond_7

    .line 1129
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->isChoice(I)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1130
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    goto :goto_2

    .line 1131
    :cond_5
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->isPlural(I)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1132
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    goto :goto_2

    .line 1133
    :cond_6
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->isSelect(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1134
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$ArgType;->SELECT:Lcom/ibm/icu/text/MessagePattern$ArgType;

    .line 1138
    :cond_7
    :goto_2
    iget-object v3, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern$ArgType;->ordinal()I

    move-result v6

    int-to-short v6, v6

    invoke-static {v3, v6}, Lcom/ibm/icu/text/MessagePattern$Part;->access$102(Lcom/ibm/icu/text/MessagePattern$Part;S)S

    .line 1139
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$ArgType;->SIMPLE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v0, v3, :cond_8

    .line 1140
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_TYPE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, v3, p2, v10, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    :cond_8
    if-ne v1, v9, :cond_a

    .line 1144
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$ArgType;->SIMPLE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v0, p2, :cond_9

    move p2, v4

    goto :goto_3

    .line 1145
    :cond_9
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "No style field for complex argument: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_a
    add-int/lit8 v4, v4, 0x1

    .line 1150
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->SIMPLE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v0, p1, :cond_b

    .line 1151
    invoke-direct {p0, v4}, Lcom/ibm/icu/text/MessagePattern;->parseSimpleStyle(I)I

    move-result p2

    goto :goto_3

    .line 1152
    :cond_b
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v0, p1, :cond_c

    .line 1153
    invoke-direct {p0, v4, p3}, Lcom/ibm/icu/text/MessagePattern;->parseChoiceStyle(II)I

    move-result p2

    goto :goto_3

    .line 1155
    :cond_c
    invoke-direct {p0, v0, v4, p3}, Lcom/ibm/icu/text/MessagePattern;->parsePluralOrSelectStyle(Lcom/ibm/icu/text/MessagePattern$ArgType;II)I

    move-result p2

    .line 1160
    :goto_3
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/4 v5, 0x1

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern$ArgType;->ordinal()I

    move-result v6

    move-object v1, p0

    move v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/MessagePattern;->addLimitPart(ILcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    add-int/2addr p2, v8

    return p2

    .line 1123
    :cond_d
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Argument type name too long: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1120
    :cond_e
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1116
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1106
    :cond_10
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1099
    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1089
    :cond_12
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Argument name too long: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1095
    :cond_13
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1072
    :cond_14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method private parseArgNumber(II)I
    .locals 1

    .line 1403
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/ibm/icu/text/MessagePattern;->parseArgNumber(Ljava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method

.method private static parseArgNumber(Ljava/lang/CharSequence;II)I
    .locals 9

    const/4 v0, -0x2

    if-lt p1, p2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, p1, 0x1

    .line 1369
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    const/16 v2, 0x39

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/16 v5, 0x30

    const/4 v6, 0x1

    if-ne p1, v5, :cond_2

    if-ne v1, p2, :cond_1

    return v4

    :cond_1
    const/4 p1, 0x0

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/16 v7, 0x31

    if-gt v7, p1, :cond_7

    if-gt p1, v2, :cond_7

    sub-int/2addr p1, v5

    :goto_0
    if-ge v1, p2, :cond_5

    add-int/lit8 v7, v1, 0x1

    .line 1384
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-gt v5, v1, :cond_4

    if-gt v1, v2, :cond_4

    const v8, 0xccccccc

    if-lt p1, v8, :cond_3

    const/4 v4, 0x1

    :cond_3
    mul-int/lit8 p1, p1, 0xa

    add-int/lit8 v1, v1, -0x30

    add-int/2addr p1, v1

    move v1, v7

    goto :goto_0

    :cond_4
    return v3

    :cond_5
    if-eqz v4, :cond_6

    return v0

    :cond_6
    return p1

    :cond_7
    return v3
.end method

.method private parseChoiceStyle(II)I
    .locals 6

    .line 1202
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v0

    .line 1203
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_8

    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7d

    if-eq v1, v2, :cond_8

    .line 1211
    :goto_0
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessagePattern;->skipDouble(I)I

    move-result v1

    sub-int v3, v1, v0

    const-string v4, "Bad choice pattern syntax: "

    if-eqz v3, :cond_7

    const v5, 0xffff

    if-gt v3, v5, :cond_6

    const/4 v3, 0x1

    .line 1220
    invoke-direct {p0, v0, v1, v3}, Lcom/ibm/icu/text/MessagePattern;->parseDouble(IIZ)V

    .line 1222
    invoke-direct {p0, v1}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v0

    .line 1223
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_5

    .line 1226
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x23

    if-eq v1, v5, :cond_1

    const/16 v5, 0x3c

    if-eq v1, v5, :cond_1

    const/16 v5, 0x2264

    if-ne v1, v5, :cond_0

    goto :goto_1

    .line 1228
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected choice separator (#<\u2264) instead of \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "\' in choice pattern "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1232
    :cond_1
    :goto_1
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/4 v5, 0x0

    invoke-direct {p0, v1, v0, v3, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, p2, 0x1

    .line 1234
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    invoke-direct {p0, v0, v5, v1, v3}, Lcom/ibm/icu/text/MessagePattern;->parseMessage(IIILcom/ibm/icu/text/MessagePattern$ArgType;)I

    move-result v0

    .line 1236
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_2

    return v0

    .line 1239
    :cond_2
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_4

    .line 1240
    invoke-direct {p0, p2}, Lcom/ibm/icu/text/MessagePattern;->inMessageFormatPattern(I)Z

    move-result p2

    if-eqz p2, :cond_3

    return v0

    .line 1241
    :cond_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_4
    add-int/lit8 v0, v0, 0x1

    .line 1246
    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v0

    goto/16 :goto_0

    .line 1224
    :cond_5
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1217
    :cond_6
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Choice number too long: "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1214
    :cond_7
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1204
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Missing choice argument pattern in \""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method private parseDouble(IIZ)V
    .locals 5

    .line 1420
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    const/4 v3, 0x0

    if-ne v0, v2, :cond_0

    if-eq v1, p2, :cond_3

    .line 1426
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v1, 0x1

    move v1, v2

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x2b

    if-ne v0, v2, :cond_1

    if-eq v1, p2, :cond_3

    .line 1431
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    move v1, v2

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/16 v4, 0x221e

    if-ne v0, v4, :cond_4

    if-eqz p3, :cond_3

    if-ne v1, p2, :cond_3

    if-eqz v2, :cond_2

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    goto :goto_1

    :cond_2
    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    :goto_1
    sub-int/2addr p2, p1

    .line 1435
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/ibm/icu/text/MessagePattern;->addArgDoublePart(DII)V

    return-void

    .line 1460
    :cond_3
    new-instance p3, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad syntax for numeric value: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_4
    :goto_2
    const/16 p3, 0x30

    if-gt p3, v0, :cond_8

    const/16 p3, 0x39

    if-gt v0, p3, :cond_8

    mul-int/lit8 v3, v3, 0xa

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v3, v0

    add-int/lit16 p3, v2, 0x7fff

    if-le v3, p3, :cond_5

    goto :goto_3

    :cond_5
    if-ne v1, p2, :cond_7

    .line 1450
    sget-object p3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    sub-int/2addr p2, p1

    if-eqz v2, :cond_6

    neg-int v3, v3

    :cond_6
    invoke-direct {p0, p3, p1, p2, v3}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    return-void

    .line 1453
    :cond_7
    iget-object p3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result p3

    move v1, v0

    move v0, p3

    goto :goto_2

    .line 1456
    :cond_8
    :goto_3
    iget-object p3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p3, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    sub-int/2addr p2, p1

    .line 1457
    invoke-direct {p0, v0, v1, p1, p2}, Lcom/ibm/icu/text/MessagePattern;->addArgDoublePart(DII)V

    return-void
.end method

.method private parseMessage(IIILcom/ibm/icu/text/MessagePattern$ArgType;)I
    .locals 10

    const/16 v0, 0x7fff

    if-gt p3, v0, :cond_12

    .line 984
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 985
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    add-int/2addr p1, p2

    .line 987
    :goto_0
    iget-object p2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-ge p1, p2, :cond_f

    .line 988
    iget-object p2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x7c

    const/16 v1, 0x23

    const/16 v3, 0x7b

    const/16 v4, 0x7d

    const/16 v5, 0x27

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne p1, v5, :cond_7

    .line 990
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v0, p1, :cond_0

    .line 993
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p1, v0, v6, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 994
    iput-boolean v7, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    goto/16 :goto_4

    .line 996
    :cond_0
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ne p1, v5, :cond_1

    .line 999
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    add-int/lit8 p2, v0, 0x1

    invoke-direct {p0, p1, v0, v7, v6}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    move p1, p2

    goto :goto_0

    .line 1000
    :cond_1
    iget-object v8, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    sget-object v9, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->DOUBLE_REQUIRED:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    if-eq v8, v9, :cond_4

    if-eq p1, v3, :cond_4

    if-eq p1, v4, :cond_4

    sget-object v3, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, v3, :cond_2

    if-eq p1, p2, :cond_4

    :cond_2
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, p2, :cond_3

    if-ne p1, v1, :cond_3

    goto :goto_1

    .line 1033
    :cond_3
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p1, v0, v6, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1034
    iput-boolean v7, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    goto/16 :goto_4

    .line 1007
    :cond_4
    :goto_1
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    add-int/lit8 p2, v0, -0x1

    invoke-direct {p0, p1, p2, v7, v6}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1010
    :goto_2
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/2addr v0, v7

    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-ltz p1, :cond_6

    add-int/lit8 v0, p1, 0x1

    .line 1012
    iget-object p2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-ge v0, p2, :cond_5

    iget-object p2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p2, v5, :cond_5

    .line 1015
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p1, v0, v7, v6}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    goto :goto_2

    .line 1018
    :cond_5
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p2, p1, v7, v6}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    goto :goto_4

    .line 1023
    :cond_6
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    .line 1025
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, p2, p1, v6, v5}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1026
    iput-boolean v7, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    goto/16 :goto_0

    .line 1037
    :cond_7
    sget-object v5, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, v5, :cond_8

    if-ne p1, v1, :cond_8

    .line 1040
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    add-int/lit8 p2, v0, -0x1

    invoke-direct {p0, p1, p2, v7, v6}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    goto :goto_4

    :cond_8
    if-ne p1, v3, :cond_9

    add-int/lit8 v0, v0, -0x1

    .line 1042
    invoke-direct {p0, v0, v7, p3}, Lcom/ibm/icu/text/MessagePattern;->parseArg(III)I

    move-result p1

    goto/16 :goto_0

    :cond_9
    if-lez p3, :cond_a

    if-eq p1, v4, :cond_b

    .line 1043
    :cond_a
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, v1, :cond_e

    if-ne p1, p2, :cond_e

    .line 1047
    :cond_b
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, p2, :cond_c

    if-ne p1, v4, :cond_c

    const/4 v5, 0x0

    goto :goto_3

    :cond_c
    const/4 v5, 0x1

    .line 1048
    :goto_3
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    add-int/lit8 p1, v0, -0x1

    move-object v1, p0

    move v4, p1

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/MessagePattern;->addLimitPart(ILcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1049
    sget-object p2, Lcom/ibm/icu/text/MessagePattern$ArgType;->CHOICE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne p4, p2, :cond_d

    return p1

    :cond_d
    return v0

    :cond_e
    :goto_4
    move p1, v0

    goto/16 :goto_0

    :cond_f
    if-lez p3, :cond_11

    .line 1058
    invoke-direct {p0, p3, p4}, Lcom/ibm/icu/text/MessagePattern;->inTopLevelChoiceMessage(ILcom/ibm/icu/text/MessagePattern$ArgType;)Z

    move-result p2

    if-eqz p2, :cond_10

    goto :goto_5

    .line 1059
    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unmatched \'{\' braces in message \""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1062
    :cond_11
    :goto_5
    sget-object v3, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/4 v5, 0x0

    move-object v1, p0

    move v4, p1

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ibm/icu/text/MessagePattern;->addLimitPart(ILcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    return p1

    .line 982
    :cond_12
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method

.method private parsePluralOrSelectStyle(Lcom/ibm/icu/text/MessagePattern$ArgType;II)I
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x1

    move v6, v2

    const/4 v7, 0x0

    const/4 v8, 0x1

    .line 1258
    :goto_0
    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v6

    .line 1259
    iget-object v9, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v6, v9, :cond_0

    const/4 v9, 0x1

    goto :goto_1

    :cond_0
    const/4 v9, 0x0

    :goto_1
    const-string v10, " pattern syntax: "

    const-string v11, "Bad "

    const-string v12, "plural"

    const-string v13, "select"

    if-nez v9, :cond_11

    .line 1260
    iget-object v14, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v14, v6}, Ljava/lang/String;->charAt(I)C

    move-result v14

    const/16 v15, 0x7d

    if-ne v14, v15, :cond_1

    goto/16 :goto_7

    .line 1276
    :cond_1
    sget-object v9, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const-string v14, "Argument selector too long: "

    const v15, 0xffff

    if-ne v1, v9, :cond_5

    iget-object v9, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v5, 0x3d

    if-ne v9, v5, :cond_5

    add-int/lit8 v5, v6, 0x1

    .line 1278
    invoke-direct {v0, v5}, Lcom/ibm/icu/text/MessagePattern;->skipDouble(I)I

    move-result v8

    sub-int v9, v8, v6

    if-ne v9, v4, :cond_3

    .line 1281
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v5, :cond_2

    goto :goto_2

    :cond_2
    move-object v12, v13

    :goto_2
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_3
    if-gt v9, v15, :cond_4

    .line 1290
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/4 v11, 0x0

    invoke-direct {v0, v10, v6, v9, v11}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1291
    invoke-direct {v0, v5, v8, v11}, Lcom/ibm/icu/text/MessagePattern;->parseDouble(IIZ)V

    move v5, v8

    const/4 v8, 0x0

    goto/16 :goto_4

    .line 1287
    :cond_4
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1293
    :cond_5
    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessagePattern;->skipIdentifier(I)I

    move-result v5

    sub-int v9, v5, v6

    if-nez v9, :cond_7

    .line 1296
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v5, :cond_6

    goto :goto_3

    :cond_6
    move-object v12, v13

    :goto_3
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1302
    :cond_7
    sget-object v10, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v10, :cond_b

    const/4 v10, 0x6

    if-ne v9, v10, :cond_b

    iget-object v10, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v5, v10, :cond_b

    iget-object v10, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    const/4 v11, 0x7

    const-string v4, "offset:"

    const/4 v15, 0x0

    invoke-virtual {v10, v6, v4, v15, v11}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v4

    if-eqz v4, :cond_b

    if-eqz v8, :cond_a

    add-int/lit8 v5, v5, 0x1

    .line 1312
    invoke-direct {v0, v5}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v4

    .line 1313
    invoke-direct {v0, v4}, Lcom/ibm/icu/text/MessagePattern;->skipDouble(I)I

    move-result v6

    if-eq v6, v4, :cond_9

    sub-int v5, v6, v4

    const v8, 0xffff

    if-gt v5, v8, :cond_8

    .line 1322
    invoke-direct {v0, v4, v6, v15}, Lcom/ibm/icu/text/MessagePattern;->parseDouble(IIZ)V

    const/4 v4, 0x1

    const/4 v8, 0x0

    goto/16 :goto_0

    .line 1319
    :cond_8
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Plural offset value too long: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1315
    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing value for plural \'offset:\' at "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1307
    :cond_a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Plural argument \'offset:\' (if present) must precede key-message pairs: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    const v4, 0xffff

    if-gt v9, v4, :cond_10

    .line 1331
    sget-object v4, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/4 v8, 0x0

    invoke-direct {v0, v4, v6, v9, v8}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    .line 1332
    iget-object v4, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    const-string v10, "other"

    invoke-virtual {v4, v6, v10, v8, v9}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v7, 0x1

    .line 1339
    :cond_c
    :goto_4
    invoke-direct {v0, v5}, Lcom/ibm/icu/text/MessagePattern;->skipWhiteSpace(I)I

    move-result v4

    .line 1340
    iget-object v5, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v4, v5, :cond_e

    iget-object v5, v0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v9, 0x7b

    if-eq v5, v9, :cond_d

    goto :goto_5

    :cond_d
    add-int/lit8 v5, v3, 0x1

    const/4 v9, 0x1

    .line 1346
    invoke-direct {v0, v4, v9, v5, v1}, Lcom/ibm/icu/text/MessagePattern;->parseMessage(IIILcom/ibm/icu/text/MessagePattern$ArgType;)I

    move-result v6

    const/4 v4, 0x1

    goto/16 :goto_0

    .line 1341
    :cond_e
    :goto_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No message fragment after "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v4, :cond_f

    goto :goto_6

    :cond_f
    move-object v12, v13

    :goto_6
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " selector: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1328
    :cond_10
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1261
    :cond_11
    :goto_7
    invoke-direct {v0, v3}, Lcom/ibm/icu/text/MessagePattern;->inMessageFormatPattern(I)Z

    move-result v3

    if-ne v9, v3, :cond_13

    .line 1262
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v5, :cond_12

    goto :goto_8

    :cond_12
    move-object v12, v13

    :goto_8
    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_13
    if-nez v7, :cond_15

    .line 1268
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing \'other\' keyword in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    if-ne v1, v4, :cond_14

    goto :goto_9

    :cond_14
    move-object v12, v13

    :goto_9
    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " pattern in \""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct/range {p0 .. p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_15
    return v6
.end method

.method private parseSimpleStyle(I)I
    .locals 6

    const/4 v0, 0x0

    move v1, p1

    const/4 v2, 0x0

    .line 1167
    :goto_0
    iget-object v3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const-string v4, "\""

    if-ge v1, v3, :cond_6

    .line 1168
    iget-object v3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x27

    if-ne v1, v3, :cond_1

    .line 1172
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1174
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Quoted literal argument style text reaches to the end of the message: \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/16 v3, 0x7b

    if-ne v1, v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/16 v3, 0x7d

    if-ne v1, v3, :cond_5

    if-lez v2, :cond_3

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v5, -0x1

    sub-int v1, v5, p1

    const v2, 0xffff

    if-gt v1, v2, :cond_4

    .line 1191
    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_STYLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-direct {p0, v2, p1, v1, v0}, Lcom/ibm/icu/text/MessagePattern;->addPart(Lcom/ibm/icu/text/MessagePattern$Part$Type;III)V

    return v5

    .line 1188
    :cond_4
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Argument style text too long: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_1
    move v1, v5

    goto :goto_0

    .line 1196
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unmatched \'{\' braces in message \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->prefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method private postParse()V
    .locals 0

    return-void
.end method

.method private preParse(Ljava/lang/String;)V
    .locals 3

    .line 963
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 967
    iput-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    const/4 p1, 0x0

    .line 968
    iput-boolean p1, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNumbers:Z

    iput-boolean p1, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNames:Z

    .line 969
    iput-boolean p1, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    .line 970
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 971
    iget-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    if-eqz p1, :cond_0

    .line 972
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    :cond_0
    return-void

    .line 964
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to parse(\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\") on frozen MessagePattern instance."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private prefix()Ljava/lang/String;
    .locals 2

    .line 1627
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ibm/icu/text/MessagePattern;->prefix(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private prefix(I)Ljava/lang/String;
    .locals 1

    .line 1623
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ibm/icu/text/MessagePattern;->prefix(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static prefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 1619
    invoke-static {p0, v0}, Lcom/ibm/icu/text/MessagePattern;->prefix(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static prefix(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 1604
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    const/16 v1, 0x18

    if-gt v0, v1, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1606
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    .line 1608
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    add-int/lit8 v1, p1, 0x18

    add-int/lit8 v1, v1, -0x4

    .line 1609
    invoke-virtual {v0, p0, p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/16 p0, 0x13

    .line 1610
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1612
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    :cond_2
    const-string p0, " ..."

    .line 1614
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private skipDouble(I)I
    .locals 2

    .line 1504
    :goto_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 1505
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-ge v0, v1, :cond_0

    const-string v1, "+-."

    .line 1507
    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_2

    :cond_0
    const/16 v1, 0x39

    if-le v0, v1, :cond_1

    const/16 v1, 0x65

    if-eq v0, v1, :cond_1

    const/16 v1, 0x45

    if-eq v0, v1, :cond_1

    const/16 v1, 0x221e

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return p1
.end method

.method private skipIdentifier(I)I
    .locals 1

    .line 1496
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ibm/icu/impl/PatternProps;->skipIdentifier(Ljava/lang/CharSequence;I)I

    move-result p1

    return p1
.end method

.method private skipWhiteSpace(I)I
    .locals 1

    .line 1492
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/ibm/icu/impl/PatternProps;->skipWhiteSpace(Ljava/lang/CharSequence;I)I

    move-result p1

    return p1
.end method

.method public static validateArgumentName(Ljava/lang/String;)I
    .locals 2

    .line 382
    invoke-static {p0}, Lcom/ibm/icu/impl/PatternProps;->isIdentifier(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x2

    return p0

    :cond_0
    const/4 v0, 0x0

    .line 385
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/ibm/icu/text/MessagePattern;->parseArgNumber(Ljava/lang/CharSequence;II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public autoQuoteApostropheDeep()Ljava/lang/String;
    .locals 5

    .line 418
    iget-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    if-nez v0, :cond_0

    .line 419
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 423
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->countParts()I

    move-result v1

    :cond_1
    :goto_0
    if-lez v1, :cond_3

    add-int/lit8 v1, v1, -0x1

    .line 426
    invoke-virtual {p0, v1}, Lcom/ibm/icu/text/MessagePattern;->getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->getType()Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v3

    sget-object v4, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v3, v4, :cond_1

    if-nez v0, :cond_2

    .line 428
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0xa

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v3, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    :cond_2
    invoke-static {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->access$000(Lcom/ibm/icu/text/MessagePattern$Part;)I

    move-result v3

    invoke-static {v2}, Lcom/ibm/icu/text/MessagePattern$Part;->access$100(Lcom/ibm/icu/text/MessagePattern$Part;)S

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    if-nez v0, :cond_4

    .line 434
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    return-object v0

    .line 436
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clear()V
    .locals 2

    .line 256
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->isFrozen()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 260
    iput-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    const/4 v0, 0x0

    .line 261
    iput-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNumbers:Z

    iput-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNames:Z

    .line 262
    iput-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->needsAutoQuoting:Z

    .line 263
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 264
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 265
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    return-void

    .line 257
    :cond_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to clear() a frozen MessagePattern instance."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clearPatternAndSetApostropheMode(Lcom/ibm/icu/text/MessagePattern$ApostropheMode;)V
    .locals 0

    .line 277
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->clear()V

    .line 278
    iput-object p1, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 912
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->isFrozen()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 915
    :cond_0
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->cloneAsThawed()Lcom/ibm/icu/text/MessagePattern;

    move-result-object v0

    return-object v0
.end method

.method public cloneAsThawed()Lcom/ibm/icu/text/MessagePattern;
    .locals 2

    .line 929
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/MessagePattern;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 933
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iput-object v1, v0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    .line 934
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 935
    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iput-object v1, v0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    :cond_0
    const/4 v1, 0x0

    .line 937
    iput-boolean v1, v0, Lcom/ibm/icu/text/MessagePattern;->frozen:Z

    return-object v0

    :catch_0
    move-exception v0

    .line 931
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic cloneAsThawed()Ljava/lang/Object;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->cloneAsThawed()Lcom/ibm/icu/text/MessagePattern;

    move-result-object v0

    return-object v0
.end method

.method public countParts()I
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 292
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_2

    .line 295
    :cond_1
    check-cast p1, Lcom/ibm/icu/text/MessagePattern;

    .line 296
    iget-object v2, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    iget-object v3, p1, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    invoke-virtual {v2, v3}, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    if-nez v2, :cond_2

    iget-object v2, p1, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_0

    :cond_2
    iget-object v3, p1, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :goto_0
    iget-object v2, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    return v0

    :cond_4
    :goto_2
    return v1
.end method

.method public freeze()Lcom/ibm/icu/text/MessagePattern;
    .locals 1

    const/4 v0, 0x1

    .line 948
    iput-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->frozen:Z

    return-object p0
.end method

.method public bridge synthetic freeze()Ljava/lang/Object;
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/ibm/icu/text/MessagePattern;->freeze()Lcom/ibm/icu/text/MessagePattern;

    move-result-object v0

    return-object v0
.end method

.method public getApostropheMode()Lcom/ibm/icu/text/MessagePattern$ApostropheMode;
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    return-object v0
.end method

.method public getLimitPartIndex(I)I
    .locals 1

    .line 569
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-static {v0}, Lcom/ibm/icu/text/MessagePattern$Part;->access$400(Lcom/ibm/icu/text/MessagePattern$Part;)I

    move-result v0

    if-ge v0, p1, :cond_0

    return p1

    :cond_0
    return v0
.end method

.method public getNumericValue(Lcom/ibm/icu/text/MessagePattern$Part;)D
    .locals 2

    .line 522
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$200(Lcom/ibm/icu/text/MessagePattern$Part;)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    .line 523
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_0

    .line 524
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$100(Lcom/ibm/icu/text/MessagePattern$Part;)S

    move-result p1

    int-to-double v0, p1

    return-wide v0

    .line 525
    :cond_0
    sget-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_DOUBLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne v0, v1, :cond_1

    .line 526
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->numericValues:Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$100(Lcom/ibm/icu/text/MessagePattern$Part;)S

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    return-wide v0

    :cond_1
    const-wide v0, -0x3e6290cbac000000L    # -1.23456789E8

    return-wide v0
.end method

.method public getPart(I)Lcom/ibm/icu/text/MessagePattern$Part;
    .locals 1

    .line 460
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    return-object p1
.end method

.method public getPartType(I)Lcom/ibm/icu/text/MessagePattern$Part$Type;
    .locals 1

    .line 473
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$200(Lcom/ibm/icu/text/MessagePattern$Part;)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object p1

    return-object p1
.end method

.method public getPatternIndex(I)I
    .locals 1

    .line 486
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$000(Lcom/ibm/icu/text/MessagePattern$Part;)I

    move-result p1

    return p1
.end method

.method public getPatternString()Ljava/lang/String;
    .locals 1

    .line 336
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public getPluralOffset(I)D
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ibm/icu/text/MessagePattern$Part;

    .line 551
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$200(Lcom/ibm/icu/text/MessagePattern$Part;)Lcom/ibm/icu/text/MessagePattern$Part$Type;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern$Part$Type;->hasNumericValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->getNumericValue(Lcom/ibm/icu/text/MessagePattern$Part;)D

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getSubstring(Lcom/ibm/icu/text/MessagePattern$Part;)Ljava/lang/String;
    .locals 2

    .line 498
    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$000(Lcom/ibm/icu/text/MessagePattern$Part;)I

    move-result v0

    .line 499
    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$300(Lcom/ibm/icu/text/MessagePattern$Part;)C

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {v1, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hasNamedArguments()Z
    .locals 1

    .line 346
    iget-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNames:Z

    return v0
.end method

.method public hasNumberedArguments()Z
    .locals 1

    .line 356
    iget-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->hasArgNumbers:Z

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    invoke-virtual {v0}, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x25

    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x25

    iget-object v1, p0, Lcom/ibm/icu/text/MessagePattern;->parts:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isFrozen()Z
    .locals 1

    .line 959
    iget-boolean v0, p0, Lcom/ibm/icu/text/MessagePattern;->frozen:Z

    return v0
.end method

.method jdkAposMode()Z
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->aposMode:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    sget-object v1, Lcom/ibm/icu/text/MessagePattern$ApostropheMode;->DOUBLE_REQUIRED:Lcom/ibm/icu/text/MessagePattern$ApostropheMode;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public parse(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;
    .locals 1

    .line 188
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->preParse(Ljava/lang/String;)V

    .line 189
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->NONE:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, v0, p1}, Lcom/ibm/icu/text/MessagePattern;->parseMessage(IIILcom/ibm/icu/text/MessagePattern$ArgType;)I

    .line 190
    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->postParse()V

    return-object p0
.end method

.method public parseChoiceStyle(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;
    .locals 0

    .line 206
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->preParse(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 207
    invoke-direct {p0, p1, p1}, Lcom/ibm/icu/text/MessagePattern;->parseChoiceStyle(II)I

    .line 208
    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->postParse()V

    return-object p0
.end method

.method public parsePluralStyle(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;
    .locals 1

    .line 224
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->preParse(Ljava/lang/String;)V

    .line 225
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->PLURAL:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/ibm/icu/text/MessagePattern;->parsePluralOrSelectStyle(Lcom/ibm/icu/text/MessagePattern$ArgType;II)I

    .line 226
    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->postParse()V

    return-object p0
.end method

.method public parseSelectStyle(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern;
    .locals 1

    .line 242
    invoke-direct {p0, p1}, Lcom/ibm/icu/text/MessagePattern;->preParse(Ljava/lang/String;)V

    .line 243
    sget-object p1, Lcom/ibm/icu/text/MessagePattern$ArgType;->SELECT:Lcom/ibm/icu/text/MessagePattern$ArgType;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/ibm/icu/text/MessagePattern;->parsePluralOrSelectStyle(Lcom/ibm/icu/text/MessagePattern$ArgType;II)I

    .line 244
    invoke-direct {p0}, Lcom/ibm/icu/text/MessagePattern;->postParse()V

    return-object p0
.end method

.method public partSubstringMatches(Lcom/ibm/icu/text/MessagePattern$Part;Ljava/lang/String;)Z
    .locals 3

    .line 511
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$000(Lcom/ibm/icu/text/MessagePattern$Part;)I

    move-result v1

    invoke-static {p1}, Lcom/ibm/icu/text/MessagePattern$Part;->access$300(Lcom/ibm/icu/text/MessagePattern$Part;)C

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2, p1}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/ibm/icu/text/MessagePattern;->msg:Ljava/lang/String;

    return-object v0
.end method
