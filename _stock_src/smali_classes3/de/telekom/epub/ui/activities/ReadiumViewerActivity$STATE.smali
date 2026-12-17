.class public final enum Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;
.super Ljava/lang/Enum;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum post:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum skip_pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

.field public static final enum skip_prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 2934
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "pre"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "prepare"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "post"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->post:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "non"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "skip_prepare"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->skip_prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const-string v1, "skip_pre"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->skip_pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const/4 v1, 0x6

    new-array v1, v1, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v8, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    aput-object v8, v1, v2

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->post:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    aput-object v2, v1, v4

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    aput-object v2, v1, v5

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->skip_prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    aput-object v2, v1, v6

    aput-object v0, v1, v7

    sput-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2934
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;
    .locals 1

    .line 2934
    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    return-object p0
.end method

.method public static values()[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;
    .locals 1

    .line 2934
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->$VALUES:[Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    invoke-virtual {v0}, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    return-object v0
.end method
