.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 1

    .line 545
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$2002(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 1

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$2002(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 1

    .line 559
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$2002(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)I

    return-void
.end method
