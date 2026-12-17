.class Lde/telekom/epub/ui/activities/UpdateActivity$2;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;->initChangeLogViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

.field final synthetic val$changeLogPage:Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

.field final synthetic val$index:I

.field final synthetic val$startAtCharacterIndex:I

.field final synthetic val$tvitem:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;Landroid/widget/TextView;Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;II)V
    .locals 0

    .line 372
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$tvitem:Landroid/widget/TextView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$changeLogPage:Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    iput p4, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$index:I

    iput p5, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$startAtCharacterIndex:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 5

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$tvitem:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 377
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$tvitem:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 381
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$tvitem:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$changeLogPage:Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->access$200(Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v0

    .line 382
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$300(Lde/telekom/epub/ui/activities/UpdateActivity;)I

    move-result v2

    if-le v1, v2, :cond_0

    .line 383
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$300(Lde/telekom/epub/ui/activities/UpdateActivity;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    .line 384
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setStartAtCharacterIndex(I)V

    .line 386
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$tvitem:Landroid/widget/TextView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    iget v3, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$index:I

    iget v4, p0, Lde/telekom/epub/ui/activities/UpdateActivity$2;->val$startAtCharacterIndex:I

    invoke-static {v2, v3, v4, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$400(Lde/telekom/epub/ui/activities/UpdateActivity;III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
