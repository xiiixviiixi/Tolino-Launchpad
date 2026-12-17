.class Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonListenerDeliverablesImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;I)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method private onPressedOverflowMenuButton(I)V
    .locals 2

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->switchToSelectionMode(I)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->enableSelectionMode(IZ)V

    .line 103
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const v0, 0x7f0800ac

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :tolino_no_heading

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const v1, 0x7f0e0357

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :tolino_no_heading
    .line 105
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const v0, 0x7f0800f0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const v1, 0x7f0e035e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onPressedOverflowMenuButtonAddToCollection()V
    .locals 1

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    return-void
.end method

.method public onPressedOverflowMenuButtonAddToCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x5

    .line 157
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDelete()V
    .locals 1

    const/4 v0, 0x3

    .line 126
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDownload()V
    .locals 1

    const/4 v0, 0x1

    .line 111
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollection()V
    .locals 2

    .line 139
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCollectionRemoveTitleInfo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl$1;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCollectionRemoveTitleInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 148
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    .line 150
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    :goto_0
    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x7

    .line 162
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonShare()V
    .locals 1

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;)V

    return-void
.end method

.method public onPressedOverflowMenuButtonUpload()V
    .locals 1

    const/4 v0, 0x2

    .line 116
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method
