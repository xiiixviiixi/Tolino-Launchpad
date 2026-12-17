.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->onErrorOccured(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;)V
    .locals 0

    .line 412
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 416
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 417
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/high16 v1, 0x300000

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showDialog(I)V

    :cond_0
    return-void
.end method
