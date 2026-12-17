.class final enum Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
.super Ljava/lang/Enum;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "NavigationDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

.field public static final enum BACK:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

.field public static final enum FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

.field public static final enum STAY:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 282
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    const-string v1, "STAY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->STAY:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    const-string v1, "FORWARD"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    const-string v1, "BACK"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->BACK:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    const/4 v1, 0x3

    new-array v1, v1, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    sget-object v5, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->STAY:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    aput-object v5, v1, v2

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 282
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
    .locals 1

    .line 282
    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
    .locals 1

    .line 282
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    return-object v0
.end method
