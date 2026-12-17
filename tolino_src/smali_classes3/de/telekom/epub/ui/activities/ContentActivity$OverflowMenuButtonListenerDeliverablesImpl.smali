.class Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonListenerDeliverablesImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V
    .locals 0

    .line 161
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method

.method private onPressedOverflowMenuButton(I)V
    .locals 2

    .line 165
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->switchToSelectionMode(I)V

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$300(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$300(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->enableSelectionMode(IZ)V

    .line 169
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const v0, 0x7f0800ac

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :tolino_no_heading

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const v1, 0x7f0e0357

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :tolino_no_heading
    .line 171
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const v0, 0x7f0800f0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const v1, 0x7f0e035e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onPressedOverflowMenuButtonAddToCollection()V
    .locals 1

    const/4 v0, 0x4

    .line 197
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonAddToCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x5

    .line 207
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDelete()V
    .locals 1

    const/4 v0, 0x3

    .line 192
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDownload()V
    .locals 1

    const/4 v0, 0x1

    .line 177
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollection()V
    .locals 0

    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x7

    .line 212
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonShare()V
    .locals 1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;)V

    return-void
.end method

.method public onPressedOverflowMenuButtonUpload()V
    .locals 1

    const/4 v0, 0x2

    .line 182
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method
