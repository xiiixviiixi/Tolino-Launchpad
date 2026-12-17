.class Lde/telekom/epub/reader/ReaderActivity$3;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->initTouchArea()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 127
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderActivity;->isFinishing()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$200(Lde/telekom/epub/reader/ReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 128
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$000(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/menu/ReaderMenuView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$000(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/menu/ReaderMenuView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->isMenuShown()Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    .line 133
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$3;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/ReaderPresenter;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_1
    return v0
.end method
