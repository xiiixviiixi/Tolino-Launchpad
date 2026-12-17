.class Lde/telekom/epub/reader/ReaderActivity$5;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->onResume()V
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

    .line 200
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 5

    .line 203
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$200(Lde/telekom/epub/reader/ReaderActivity;)Z

    move-result v0

    .line 204
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lde/telekom/epub/reader/ReaderActivity;->access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    .line 205
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v1

    .line 206
    iget-object v3, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v3}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object v3

    xor-int/lit8 v4, v1, 0x1

    invoke-static {v2, v4}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/reader/ReaderPresenter;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    .line 207
    iget-object v3, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v3}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object v3

    const/4 v4, 0x0

    xor-int/2addr v1, v2

    invoke-static {v4, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v3, v1}, Lde/telekom/epub/reader/ReaderPresenter;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    .line 208
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/reader/ReaderActivity;->access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    return-void
.end method

.method public onPreviousView()V
    .locals 4

    .line 213
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$200(Lde/telekom/epub/reader/ReaderActivity;)Z

    move-result v0

    .line 214
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lde/telekom/epub/reader/ReaderActivity;->access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    .line 215
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v1

    .line 216
    iget-object v3, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v3}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object v3

    invoke-static {v2, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v3, v2}, Lde/telekom/epub/reader/ReaderPresenter;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    .line 217
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v2}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v2, v1}, Lde/telekom/epub/reader/ReaderPresenter;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    .line 218
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$5;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/reader/ReaderActivity;->access$202(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    return-void
.end method
