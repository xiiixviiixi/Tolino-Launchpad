.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonListenerCollectionsImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;I)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method private onPressedOverflowMenuButton(I)V
    .locals 2

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$200(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->switchToSelectionMode(I)V

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    iget v0, v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$302(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Z)Z

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    goto :goto_0

    .line 114
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->enableSelectMode(I)V

    .line 116
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v0, 0x7f0800ac

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :tolino_no_heading

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v1, 0x7f0e0357

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :tolino_no_heading
    .line 118
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v0, 0x7f0800f0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v1, 0x7f0e035f

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onPressedOverflowMenuButtonDeleteCollections()V
    .locals 2

    .line 124
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCollectionDeleteInfo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl$1;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCollectionDeleteInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 137
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->onPressedOverflowMenuButton(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPressedOverflowMenuButtonDownloadAll()V
    .locals 1

    const/4 v0, 0x1

    .line 143
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonUploadAll()V
    .locals 1

    const/4 v0, 0x2

    .line 148
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method
