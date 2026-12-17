.class public final enum Lcom/hughes/android/dictionary/engine/RowMatchType;
.super Ljava/lang/Enum;
.source "RowMatchType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hughes/android/dictionary/engine/RowMatchType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hughes/android/dictionary/engine/RowMatchType;

.field public static final enum BAG_OF_WORDS_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

.field public static final enum NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

.field public static final enum ORDERED_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

.field public static final enum TITLE_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 18
    new-instance v0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    const-string v1, "TITLE_MATCH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/hughes/android/dictionary/engine/RowMatchType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/RowMatchType;->TITLE_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    .line 19
    new-instance v0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    const-string v1, "ORDERED_MATCH"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/hughes/android/dictionary/engine/RowMatchType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/RowMatchType;->ORDERED_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    .line 20
    new-instance v0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    const-string v1, "BAG_OF_WORDS_MATCH"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/hughes/android/dictionary/engine/RowMatchType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/RowMatchType;->BAG_OF_WORDS_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    .line 21
    new-instance v0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    const-string v1, "NO_MATCH"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/hughes/android/dictionary/engine/RowMatchType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hughes/android/dictionary/engine/RowMatchType;->NO_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    const/4 v1, 0x4

    new-array v1, v1, [Lcom/hughes/android/dictionary/engine/RowMatchType;

    .line 17
    sget-object v6, Lcom/hughes/android/dictionary/engine/RowMatchType;->TITLE_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    aput-object v6, v1, v2

    sget-object v2, Lcom/hughes/android/dictionary/engine/RowMatchType;->ORDERED_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    aput-object v2, v1, v3

    sget-object v2, Lcom/hughes/android/dictionary/engine/RowMatchType;->BAG_OF_WORDS_MATCH:Lcom/hughes/android/dictionary/engine/RowMatchType;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lcom/hughes/android/dictionary/engine/RowMatchType;->$VALUES:[Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hughes/android/dictionary/engine/RowMatchType;
    .locals 1

    .line 17
    const-class v0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object p0
.end method

.method public static values()[Lcom/hughes/android/dictionary/engine/RowMatchType;
    .locals 1

    .line 17
    sget-object v0, Lcom/hughes/android/dictionary/engine/RowMatchType;->$VALUES:[Lcom/hughes/android/dictionary/engine/RowMatchType;

    invoke-virtual {v0}, [Lcom/hughes/android/dictionary/engine/RowMatchType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hughes/android/dictionary/engine/RowMatchType;

    return-object v0
.end method
