.class Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppInitializationListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V
    .locals 0

    .line 216
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 220
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;-><init>(Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;-><init>(Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
