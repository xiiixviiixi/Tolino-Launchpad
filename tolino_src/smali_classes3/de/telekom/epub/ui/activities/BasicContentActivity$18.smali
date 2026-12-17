.class Lde/telekom/epub/ui/activities/BasicContentActivity$18;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->initEmptyLibraryButton(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 1751
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1755
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    if-eqz p1, :cond_1

    .line 1757
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1758
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p1, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    goto :goto_0

    .line 1760
    :cond_0
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p1, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 1762
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v1, v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1763
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;->executeClickAction()V

    goto :goto_1

    .line 1766
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showNoResellerConfigDialog()V

    :cond_2
    :goto_1
    return-void
.end method
