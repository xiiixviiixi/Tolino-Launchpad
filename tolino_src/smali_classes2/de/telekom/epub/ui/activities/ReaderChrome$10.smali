.class Lde/telekom/epub/ui/activities/ReaderChrome$10;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->tuneFontDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$fd:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$10;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$10;->val$fd:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    const/4 v0, 0x3

    if-ne p2, v0, :cond_1

    :cond_0
    new-instance p2, Lde/telekom/epub/ui/activities/ReaderChrome$10$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$10$1;-><init>(Lde/telekom/epub/ui/activities/ReaderChrome$10;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    new-instance p2, Lde/telekom/epub/ui/activities/ReaderChrome$10$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReaderChrome$10$2;-><init>(Lde/telekom/epub/ui/activities/ReaderChrome$10;)V

    const-wide/16 v0, 0x78

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
