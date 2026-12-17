.class Lde/telekom/epub/ui/dialog/WifiDialog$4;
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

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$textView:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/WifiDialog;Landroid/widget/ImageView;Lde/telekom/epub/ui/views/TelekomTextView;)V
    .locals 0

    .line 841
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->val$imageView:Landroid/widget/ImageView;

    iput-object p3, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 844
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->val$imageView:Landroid/widget/ImageView;

    const v0, 0x7f0701bb

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 845
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0e062a

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 846
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const v0, 0x7f080718

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 847
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 849
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$4;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->access$500(Lde/telekom/epub/ui/dialog/WifiDialog;)V

    return-void
.end method
