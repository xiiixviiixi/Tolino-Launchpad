.class Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;
.super Ljava/lang/Object;
.source "HardcoverAccount.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverAccount;->wire(Landroid/app/Activity;)V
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

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 60
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverPrefs;->isLoggedIn(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 61
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverAccount;->confirmSignOut(Landroid/app/Activity;)V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->access$000(Landroid/app/Activity;)V

    goto :goto_18

    .line 63
    :cond_e
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;->val$activity:Landroid/app/Activity;

    new-instance v0, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount$2$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverAccount$2;)V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 71
    :goto_18
    return-void
.end method
