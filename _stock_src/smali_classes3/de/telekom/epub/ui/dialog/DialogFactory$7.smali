.class final Lde/telekom/epub/ui/dialog/DialogFactory$7;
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

    .line 666
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$7;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 670
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 671
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$7;->val$context:Landroid/content/Context;

    const-class v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 672
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$7;->val$context:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    const/16 v0, 0xd

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
