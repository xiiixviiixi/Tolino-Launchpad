.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initTabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

.field final synthetic val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V
    .locals 0

    .line 443
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 447
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 448
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 449
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 451
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 452
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isActivityStackEmpty:Z

    if-eqz v0, :cond_0

    const-string v0, "de.telekom.epub.intent.EXTRA_IS_ACTIVITY_STACK_EMPTY"

    .line 453
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 455
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivity(Landroid/content/Intent;)V

    .line 456
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->finish()V

    return-void
.end method
