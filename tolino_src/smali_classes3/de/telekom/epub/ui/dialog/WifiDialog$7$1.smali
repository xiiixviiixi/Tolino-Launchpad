.class Lde/telekom/epub/ui/dialog/WifiDialog$7$1;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/dialog/WifiDialog$7;

.field final synthetic val$button:Lde/telekom/epub/ui/views/TelekomButton;

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$textView:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog$7;Landroid/widget/ImageView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomButton;)V
    .locals 0

    .line 966
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->this$1:Lde/telekom/epub/ui/dialog/WifiDialog$7;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$imageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p4, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$button:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 969
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$imageView:Landroid/widget/ImageView;

    const v0, 0x7f0701bb

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 970
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0e062a

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 971
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$button:Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    .line 972
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->val$button:Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 973
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->this$1:Lde/telekom/epub/ui/dialog/WifiDialog$7;

    iget-object p1, p1, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$700(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    .line 974
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    if-nez p1, :cond_0

    .line 975
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;->this$1:Lde/telekom/epub/ui/dialog/WifiDialog$7;

    iget-object p1, p1, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$500(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    :cond_0
    return-void
.end method
