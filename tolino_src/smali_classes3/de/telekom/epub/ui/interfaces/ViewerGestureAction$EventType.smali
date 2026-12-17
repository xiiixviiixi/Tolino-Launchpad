.class public final enum Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;
.super Ljava/lang/Enum;
.source "ViewerGestureAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/interfaces/ViewerGestureAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

.field public static final enum FASTPAGETURN:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

.field public static final enum SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

.field public static final enum TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 17
    new-instance v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    const-string v1, "TAP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    new-instance v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    const-string v1, "SWIPE"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    new-instance v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    const-string v1, "FASTPAGETURN"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->FASTPAGETURN:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    sget-object v5, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->$VALUES:[Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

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

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;
    .locals 1

    .line 17
    const-class v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;
    .locals 1

    .line 17
    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->$VALUES:[Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    return-object v0
.end method
