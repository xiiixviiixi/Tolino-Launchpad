.class final Lde/telekom/epub/ui/dialog/DialogFactory$11;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;->createTelekomEncryptionDialog(Landroid/app/Activity;Z)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/app/Activity;

.field final synthetic val$finishActivity:Z


# direct methods
.method constructor <init>(ZLandroid/app/Activity;)V
    .locals 0

    .line 1370
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$11;->val$finishActivity:Z

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$11;->val$context:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1373
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1374
    iget-boolean p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$11;->val$finishActivity:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$11;->val$context:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1375
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$11;->val$context:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
