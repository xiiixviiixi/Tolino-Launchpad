.class Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;
.super Ljava/lang/Object;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonListenerDeliverablesImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    return-void
.end method

.method private onPressedOverflowMenuButton(I)V
    .locals 2

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->switchToSelectionMode(I)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->enableSelectionMode(IZ)V

    .line 83
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const v0, 0x7f0800ac

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :tolino_no_heading

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const v1, 0x7f0e0357

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :tolino_no_heading
    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const v0, 0x7f0800f0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const v1, 0x7f0e035e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onPressedOverflowMenuButtonAddToCollection()V
    .locals 1

    const/4 v0, 0x4

    .line 111
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonAddToCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x5

    .line 121
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDelete()V
    .locals 1

    const/4 v0, 0x3

    .line 106
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonDownload()V
    .locals 1

    const/4 v0, 0x1

    .line 91
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollection()V
    .locals 0

    return-void
.end method

.method public onPressedOverflowMenuButtonRemoveFromCollectionFinishedReading()V
    .locals 1

    const/4 v0, 0x7

    .line 126
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonShare()V
    .locals 1

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;)V

    return-void
.end method

.method public onPressedOverflowMenuButtonUpload()V
    .locals 1

    const/4 v0, 0x2

    .line 96
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method
