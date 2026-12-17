.class Lde/telekom/epub/ui/dialog/WifiDialog$7;
.super Ljava/lang/Object;
.source "WifiDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/WifiDialog;->failedWPS()V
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

    .line 950
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "failedWPS()"

    .line 953
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 954
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const v2, 0x7f08071f

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0700b5

    .line 955
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 956
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 958
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const v3, 0x7f080720

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0e0628

    .line 959
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 960
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 961
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/WifiDialog$7;->this$0:Lde/telekom/epub/ui/dialog/WifiDialog;

    const v4, 0x7f080718

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/dialog/WifiDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomButton;

    .line 962
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    const/4 v0, 0x1

    .line 964
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    const v0, 0x7f0e0627

    .line 965
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setText(I)V

    .line 966
    new-instance v0, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;

    invoke-direct {v0, p0, v1, v2, v3}, Lde/telekom/epub/ui/dialog/WifiDialog$7$1;-><init>(Lde/telekom/epub/ui/dialog/WifiDialog$7;Landroid/widget/ImageView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomButton;)V

    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
