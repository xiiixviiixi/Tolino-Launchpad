.class Lde/telekom/epub/ui/activities/BasicViewerActivity$26;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->showRecommendations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$controlledView:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 0

    .line 3072
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;->val$controlledView:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 0

    return-void
.end method

.method public onPreviousView()V
    .locals 2

    .line 3080
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 3081
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;->val$controlledView:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method
