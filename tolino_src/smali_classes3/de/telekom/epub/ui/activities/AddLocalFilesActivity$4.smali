.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;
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

    .line 838
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;->val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 842
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->rootView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 843
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;->val$searchResultWithoutExternalSdcardFiles:Ljava/util/List;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$1200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    return-void
.end method
