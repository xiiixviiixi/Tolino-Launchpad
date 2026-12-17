.class Lde/telekom/epub/debug/fragments/OptionPage2$2;
.super Ljava/lang/Object;
.source "OptionPage2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage2;->initInstallApk(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

.field final synthetic val$uninstallApkButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage2;Landroid/widget/Button;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$2;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage2$2;->val$uninstallApkButton:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 81
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$2;->val$uninstallApkButton:Landroid/widget/Button;

    const-string v0, "Uninstalling..."

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 82
    new-instance p1, Ljava/lang/ProcessBuilder;

    const-string v0, "pm"

    const-string v1, "uninstall"

    const-string v2, "de.telekom.epub"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
