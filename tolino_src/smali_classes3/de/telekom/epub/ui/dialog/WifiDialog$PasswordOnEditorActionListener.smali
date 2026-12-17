.class Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PasswordOnEditorActionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/WifiDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;Lde/telekom/epub/ui/dialog/WifiDialog$1;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_2

    .line 92
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$000(Lde/telekom/epub/ui/dialog/WifiDialog;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 93
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const/4 p2, -0x1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$100(Lde/telekom/epub/ui/dialog/WifiDialog;I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$100(Lde/telekom/epub/ui/dialog/WifiDialog;I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    goto :goto_0

    .line 96
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const p2, 0x11111111

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$100(Lde/telekom/epub/ui/dialog/WifiDialog;I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 97
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$PasswordOnEditorActionListener;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$100(Lde/telekom/epub/ui/dialog/WifiDialog;I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
