.class final Lde/telekom/epub/ui/dialog/DialogFactory$9;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 731
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 735
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 736
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9;->val$context:Landroid/content/Context;

    instance-of p1, p1, Lde/telekom/epub/ui/activities/BaseActivity;

    if-eqz p1, :cond_0

    .line 737
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 740
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9;->val$context:Landroid/content/Context;

    check-cast p1, Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 p2, 0x1

    .line 741
    invoke-virtual {p1, p2, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 742
    new-instance v0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;-><init>(Lde/telekom/epub/ui/dialog/DialogFactory$9;Lde/telekom/epub/ui/activities/BaseActivity;)V

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->sync(ZLjava/lang/Runnable;)V

    :cond_0
    return-void
.end method
