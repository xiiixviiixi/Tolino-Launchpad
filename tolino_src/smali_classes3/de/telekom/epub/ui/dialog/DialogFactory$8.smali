.class final Lde/telekom/epub/ui/dialog/DialogFactory$8;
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

    .line 676
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$8;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 680
    new-instance p2, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$8;->val$context:Landroid/content/Context;

    const-class v1, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 681
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$8;->val$context:Landroid/content/Context;

    invoke-virtual {v0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 682
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
