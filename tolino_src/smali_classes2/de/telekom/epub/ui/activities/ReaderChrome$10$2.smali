.class Lde/telekom/epub/ui/activities/ReaderChrome$10$2;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome$10;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReaderChrome$10;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReaderChrome$10;)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$10$2;->this$0:Lde/telekom/epub/ui/activities/ReaderChrome$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$10$2;->this$0:Lde/telekom/epub/ui/activities/ReaderChrome$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReaderChrome$10;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$10$2;->this$0:Lde/telekom/epub/ui/activities/ReaderChrome$10;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReaderChrome$10;->val$fd:Landroid/app/Dialog;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    return-void
.end method
