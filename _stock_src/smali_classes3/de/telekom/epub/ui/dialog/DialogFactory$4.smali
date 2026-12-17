.class final Lde/telekom/epub/ui/dialog/DialogFactory$4;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 487
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 p3, 0x0

    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    .line 491
    instance-of p2, p1, Landroid/app/ProgressDialog;

    if-eqz p2, :cond_0

    check-cast p1, Landroid/app/ProgressDialog;

    .line 492
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->isIndeterminate()Z

    move-result p2

    if-nez p2, :cond_0

    .line 493
    invoke-virtual {p1, p3}, Landroid/app/ProgressDialog;->setProgress(I)V

    const/16 p2, 0x64

    .line 494
    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMax(I)V

    :cond_0
    return p3
.end method
