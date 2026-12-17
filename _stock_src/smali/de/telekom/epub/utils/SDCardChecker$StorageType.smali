.class public final enum Lde/telekom/epub/utils/SDCardChecker$StorageType;
.super Ljava/lang/Enum;
.source "SDCardChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/SDCardChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StorageType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/utils/SDCardChecker$StorageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum ETC:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum EXTRACT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

.field public static final enum TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 29
    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "PDF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "EPUB"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "TXT"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "BITMAP"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "DOCUMENT"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "ETC"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->ETC:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    new-instance v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const-string v1, "EXTRACT"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lde/telekom/epub/utils/SDCardChecker$StorageType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EXTRACT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    const/4 v1, 0x7

    new-array v1, v1, [Lde/telekom/epub/utils/SDCardChecker$StorageType;

    .line 28
    sget-object v9, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v9, v1, v2

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v2, v1, v6

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->ETC:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lde/telekom/epub/utils/SDCardChecker$StorageType;->$VALUES:[Lde/telekom/epub/utils/SDCardChecker$StorageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/utils/SDCardChecker$StorageType;
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/utils/SDCardChecker$StorageType;
    .locals 1

    .line 28
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->$VALUES:[Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-virtual {v0}, [Lde/telekom/epub/utils/SDCardChecker$StorageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/utils/SDCardChecker$StorageType;

    return-object v0
.end method
