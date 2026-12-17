.class Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;
.super Ljava/lang/Object;
.source "ControllerSearch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/search/ControllerSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchMenuButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearch;


# direct methods
.method private constructor <init>(Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/search/ControllerSearch;Lde/telekom/epub/search/ControllerSearch$1;)V
    .locals 0

    .line 300
    invoke-direct {p0, p1}, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;-><init>(Lde/telekom/epub/search/ControllerSearch;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 304
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    iget-object v0, v0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 305
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {v1}, Lde/telekom/epub/search/ControllerSearch;->access$300(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/FrameLayout;

    move-result-object v1

    const-string v2, ""

    if-ne p1, v1, :cond_0

    if-eqz v0, :cond_3

    .line 307
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {p1}, Lde/telekom/epub/search/ControllerSearch;->access$400(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearch;->resetSearchResults()V

    .line 309
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {p1}, Lde/telekom/epub/search/ControllerSearch;->access$500(Lde/telekom/epub/search/ControllerSearch;)Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuInvisible()V

    const-string p1, "input_method"

    .line 310
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 311
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearch;->access$400(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_0

    .line 313
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {v1}, Lde/telekom/epub/search/ControllerSearch;->access$600(Lde/telekom/epub/search/ControllerSearch;)Lcom/shamanland/fonticon/FontIconView;

    move-result-object v1

    if-ne p1, v1, :cond_1

    .line 314
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {p1}, Lde/telekom/epub/search/ControllerSearch;->access$100(Lde/telekom/epub/search/ControllerSearch;)V

    goto :goto_0

    .line 315
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {v1}, Lde/telekom/epub/search/ControllerSearch;->access$700(Lde/telekom/epub/search/ControllerSearch;)Landroid/view/View;

    move-result-object v1

    if-ne p1, v1, :cond_3

    if-eqz v0, :cond_2

    .line 317
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setLastTimeSurfaceFlingerActive(J)V

    .line 319
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    .line 320
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {p1}, Lde/telekom/epub/search/ControllerSearch;->access$400(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void
.end method
