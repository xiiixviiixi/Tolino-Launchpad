.class Lde/telekom/epub/reader/ReaderActivity$9;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->initReco(Landroid/view/ViewGroup;Lde/telekom/epub/reader/model/Recommendation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;

.field final synthetic val$reco:Lde/telekom/epub/reader/model/Recommendation;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;Lde/telekom/epub/reader/model/Recommendation;)V
    .locals 0

    .line 387
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$9;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderActivity$9;->val$reco:Lde/telekom/epub/reader/model/Recommendation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 390
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$9;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$9;->val$reco:Lde/telekom/epub/reader/model/Recommendation;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleRecommendationClicked(Lde/telekom/epub/reader/model/Recommendation;)V

    return-void
.end method
