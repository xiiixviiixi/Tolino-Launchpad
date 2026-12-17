.class public final enum Lde/telekom/epub/reader/touch/ReaderTouchEventType;
.super Ljava/lang/Enum;
.source "ReaderTouchEventType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/touch/ReaderTouchEventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/touch/ReaderTouchEventType;

.field public static final enum LONG_PRESS:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

.field public static final enum NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

.field public static final enum PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

.field public static final enum SHOW_MENU:Lde/telekom/epub/reader/touch/ReaderTouchEventType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 8
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    const-string v1, "NEXT_PAGE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    .line 9
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    const-string v1, "PREVIOUS_PAGE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    .line 10
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    const-string v1, "SHOW_MENU"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->SHOW_MENU:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    .line 11
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    const-string v1, "LONG_PRESS"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/reader/touch/ReaderTouchEventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->LONG_PRESS:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    .line 7
    sget-object v6, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->SHOW_MENU:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->$VALUES:[Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/touch/ReaderTouchEventType;
    .locals 1

    .line 7
    const-class v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/touch/ReaderTouchEventType;
    .locals 1

    .line 7
    sget-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->$VALUES:[Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/touch/ReaderTouchEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object v0
.end method
