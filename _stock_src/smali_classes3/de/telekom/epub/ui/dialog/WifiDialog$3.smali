.class Lde/telekom/epub/ui/dialog/WifiDialog$3;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->selectTabView(I)V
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

    .line 811
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$3;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 814
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$3;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$400(Lde/telekom/epub/ui/dialog/WifiDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 815
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$3;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$400(Lde/telekom/epub/ui/dialog/WifiDialog;)Landroid/content/DialogInterface$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/WifiDialog$3;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const v1, 0x11111111

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
