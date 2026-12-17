.class public final enum Lcom/ibm/icu/text/MessagePattern$Part$Type;
.super Ljava/lang/Enum;
.source "MessagePattern.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/MessagePattern$Part;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ibm/icu/text/MessagePattern$Part$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_DOUBLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_STYLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum ARG_TYPE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

.field public static final enum SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 677
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "MSG_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 687
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "MSG_LIMIT"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 696
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "SKIP_SYNTAX"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 704
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "INSERT_CHAR"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 713
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "REPLACE_NUMBER"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 721
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_START"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 733
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_LIMIT"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 739
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_NUMBER"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 746
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_NAME"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 753
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_TYPE"

    const/16 v11, 0x9

    invoke-direct {v0, v1, v11}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_TYPE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 760
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_STYLE"

    const/16 v12, 0xa

    invoke-direct {v0, v1, v12}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_STYLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 767
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_SELECTOR"

    const/16 v13, 0xb

    invoke-direct {v0, v1, v13}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 775
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_INT"

    const/16 v14, 0xc

    invoke-direct {v0, v1, v14}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 784
    new-instance v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const-string v1, "ARG_DOUBLE"

    const/16 v15, 0xd

    invoke-direct {v0, v1, v15}, Lcom/ibm/icu/text/MessagePattern$Part$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_DOUBLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    const/16 v1, 0xe

    new-array v1, v1, [Lcom/ibm/icu/text/MessagePattern$Part$Type;

    .line 666
    sget-object v16, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v16, v1, v2

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->MSG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v3

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->SKIP_SYNTAX:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v4

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->INSERT_CHAR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v5

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->REPLACE_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v6

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_START:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v7

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_LIMIT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v8

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NUMBER:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v9

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_NAME:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v10

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_TYPE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v11

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_STYLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v12

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_SELECTOR:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v13

    sget-object v2, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    aput-object v2, v1, v14

    aput-object v0, v1, v15

    sput-object v1, Lcom/ibm/icu/text/MessagePattern$Part$Type;->$VALUES:[Lcom/ibm/icu/text/MessagePattern$Part$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 666
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ibm/icu/text/MessagePattern$Part$Type;
    .locals 1

    .line 666
    const-class v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ibm/icu/text/MessagePattern$Part$Type;

    return-object p0
.end method

.method public static values()[Lcom/ibm/icu/text/MessagePattern$Part$Type;
    .locals 1

    .line 666
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->$VALUES:[Lcom/ibm/icu/text/MessagePattern$Part$Type;

    invoke-virtual {v0}, [Lcom/ibm/icu/text/MessagePattern$Part$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ibm/icu/text/MessagePattern$Part$Type;

    return-object v0
.end method


# virtual methods
.method public hasNumericValue()Z
    .locals 1

    .line 794
    sget-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_INT:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/ibm/icu/text/MessagePattern$Part$Type;->ARG_DOUBLE:Lcom/ibm/icu/text/MessagePattern$Part$Type;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
