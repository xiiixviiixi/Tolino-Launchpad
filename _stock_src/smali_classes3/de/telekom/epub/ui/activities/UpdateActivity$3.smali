.class Lde/telekom/epub/ui/activities/UpdateActivity$3;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 453
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$3;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 457
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$3;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->finish()V

    .line 458
    invoke-static {}, Lde/telekom/epub/ui/activities/BaseActivity;->getOptionalUpdateListener()Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 459
    invoke-static {}, Lde/telekom/epub/ui/activities/BaseActivity;->getOptionalUpdateListener()Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;->executeClickAction()V

    .line 460
    invoke-static {}, Lde/telekom/epub/ui/activities/BaseActivity;->resetOptionalUpdateListener()V

    .line 462
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/RxBus$EventUpdaterClosed;

    invoke-direct {v0}, Lde/telekom/epub/utils/RxBus$EventUpdaterClosed;-><init>()V

    .line 463
    invoke-virtual {p1, v0}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    return-void
.end method
