.class Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/search/ControllerSearchResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchMenuButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;


# direct methods
.method private constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Lde/telekom/epub/search/ControllerSearchResult$1;)V
    .locals 0

    .line 357
    invoke-direct {p0, p1}, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;-><init>(Lde/telekom/epub/search/ControllerSearchResult;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 361
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$700(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 362
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearchResult;->showNextSearchResult()V

    goto :goto_0

    .line 363
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$800(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 364
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$SearchMenuButtonListener;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearchResult;->showPreviousSearchResult()V

    :cond_1
    :goto_0
    return-void
.end method
