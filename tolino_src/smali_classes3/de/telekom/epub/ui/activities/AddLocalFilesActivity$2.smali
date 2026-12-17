.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showDeleteOrImportScreen(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

.field final synthetic val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V
    .locals 0

    .line 793
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 797
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 799
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$500(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne p1, v1, :cond_0

    .line 802
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e0078

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 804
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f0e0077

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 806
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$500(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f08007e

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0800e6

    .line 811
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    .line 812
    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0602c3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 814
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 815
    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 816
    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/PagingView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 818
    new-instance v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FoundFilesContentAdapter;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;

    invoke-direct {v2, v3, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FoundFilesContentAdapter;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    const/16 v3, 0x13

    .line 820
    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 821
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v2, 0x7f080077

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    .line 822
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 823
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$1100(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->setPagingViewVisible(Z)V

    return-void
.end method
