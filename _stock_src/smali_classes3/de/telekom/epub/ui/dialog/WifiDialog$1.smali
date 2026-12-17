.class Lde/telekom/epub/ui/dialog/WifiDialog$1;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 552
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$1;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 555
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 556
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    const/4 v0, 0x0

    .line 557
    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->cancelWps(Landroid/net/wifi/WifiManager$WpsCallback;)V

    goto :goto_0

    .line 559
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$1;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$200(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    .line 561
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$1;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->dismiss()V

    return-void
.end method
