.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;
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

    .line 460
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 464
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 465
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 466
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    return-void
.end method
