.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BackButtonClickListener"
.end annotation


# instance fields
.field private pagingViewVisible:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Z)V
    .locals 0

    .line 413
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 410
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->pagingViewVisible:Z

    .line 414
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->pagingViewVisible:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 420
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->pagingViewVisible:Z

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    .line 421
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v1, 0x7f08007e

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 422
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 423
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    const v0, 0x7f080077

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 424
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$500(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e01b6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->pagingViewVisible:Z

    goto :goto_0

    .line 427
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->rootView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 428
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    :goto_0
    return-void
.end method

.method public setPagingViewVisible(Z)V
    .locals 0

    .line 434
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;->pagingViewVisible:Z

    return-void
.end method
