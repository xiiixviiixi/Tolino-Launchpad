.class Lde/telekom/epub/ui/activities/EpubViewerActivity$6;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/EpubViewerActivity$OnFinishedMakeViewScreenshotListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->onPause()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1852
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$6;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishedMakeScreenshot()V
    .locals 2

    .line 1856
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$6;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v1, "save screenshot"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method
