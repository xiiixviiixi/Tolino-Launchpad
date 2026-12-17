.class final enum Lde/telekom/epub/reader/ReaderPresenter$GestureMode;
.super Ljava/lang/Enum;
.source "ReaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/ReaderPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "GestureMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/reader/ReaderPresenter$GestureMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

.field public static final enum DOWN_1_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

.field public static final enum DOWN_2_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

.field public static final enum NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

.field public static final enum PINCH_ZOOM:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 132
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const-string v1, "DOWN_1_FINGER"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_1_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const-string v1, "DOWN_2_FINGER"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_2_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const-string v1, "PINCH_ZOOM"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->PINCH_ZOOM:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    sget-object v6, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_1_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_2_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->$VALUES:[Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/reader/ReaderPresenter$GestureMode;
    .locals 1

    .line 132
    const-class v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/reader/ReaderPresenter$GestureMode;
    .locals 1

    .line 132
    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->$VALUES:[Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    invoke-virtual {v0}, [Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    return-object v0
.end method
