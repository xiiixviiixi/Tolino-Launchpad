.class Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;
.super Ljava/lang/Object;
.source "HardcoverAccount.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverAccount;->confirmSignOut(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 89
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 90
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->logout(Landroid/content/Context;)V

    .line 91
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$3;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->wire(Landroid/app/Activity;)V

    .line 92
    return-void
.end method
