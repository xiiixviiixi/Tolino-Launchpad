.class public final enum Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;
.super Ljava/lang/Enum;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DIRECTION"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

.field public static final enum left:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

.field public static final enum non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

.field public static final enum right:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

.field public static final enum self:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 2930
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const-string v1, "left"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->left:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const-string v1, "right"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->right:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const-string v1, "self"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->self:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const-string v1, "non"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const/4 v1, 0x4

    new-array v1, v1, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sget-object v6, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->left:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    aput-object v6, v1, v2

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->right:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->self:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2930
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;
    .locals 1

    .line 2930
    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;
    .locals 1

    .line 2930
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    return-object v0
.end method
