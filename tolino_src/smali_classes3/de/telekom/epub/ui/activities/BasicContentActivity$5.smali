.class Lde/telekom/epub/ui/activities/BasicContentActivity$5;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
    .locals 0

    .line 671
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$5;->val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 674
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$5;->val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;->onClickedAnyMenuButton()V

    .line 675
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$600(Lde/telekom/epub/ui/activities/BasicContentActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$600(Lde/telekom/epub/ui/activities/BasicContentActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
