.class Lde/telekom/epub/ui/activities/SearchActivity$4;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initSearchResultBibliothekList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 665
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$4;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 1

    .line 669
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$4;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->alertOptionalUpdateIfAvailable(Z)Z

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 1

    .line 675
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$4;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->alertOptionalUpdateIfAvailable(Z)Z

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 1

    .line 681
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$4;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->alertOptionalUpdateIfAvailable(Z)Z

    return-void
.end method
