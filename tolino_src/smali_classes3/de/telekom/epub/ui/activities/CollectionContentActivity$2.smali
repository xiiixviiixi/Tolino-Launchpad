.class Lde/telekom/epub/ui/activities/CollectionContentActivity$2;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 416
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 2

    .line 420
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 421
    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$1102(I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 2

    .line 427
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 428
    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$1102(I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 2

    .line 434
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 435
    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$1102(I)I

    return-void
.end method
