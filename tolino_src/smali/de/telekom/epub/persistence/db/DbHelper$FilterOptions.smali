.class public final enum Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;
.super Ljava/lang/Enum;
.source "DbHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/persistence/db/DbHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FilterOptions"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum ALL:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum ALL_EXCEPT_SKOTI:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum BOOKS_AND_DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum MAGAZINES_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum NEWSPAPERS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum PRESS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

.field public static final enum SKOTI_BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 83
    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "ALL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "BOOKS_ONLY"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "PRESS_ONLY"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->PRESS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "DOCUMENTS_ONLY"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "MAGAZINES_ONLY"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->MAGAZINES_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "NEWSPAPERS_ONLY"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->NEWSPAPERS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "BOOKS_AND_DOCUMENTS_ONLY"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->BOOKS_AND_DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "ALL_EXCEPT_SKOTI"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL_EXCEPT_SKOTI:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    new-instance v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const-string v1, "SKOTI_BOOKS_ONLY"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->SKOTI_BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    const/16 v1, 0x9

    new-array v1, v1, [Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    .line 82
    sget-object v11, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v11, v1, v2

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->BOOKS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->PRESS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->MAGAZINES_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->NEWSPAPERS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v7

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->BOOKS_AND_DOCUMENTS_ONLY:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v8

    sget-object v2, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->ALL_EXCEPT_SKOTI:Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    aput-object v2, v1, v9

    aput-object v0, v1, v10

    sput-object v1, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->$VALUES:[Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;
    .locals 1

    .line 82
    const-class v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;
    .locals 1

    .line 82
    sget-object v0, Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->$VALUES:[Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    invoke-virtual {v0}, [Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/persistence/db/DbHelper$FilterOptions;

    return-object v0
.end method
