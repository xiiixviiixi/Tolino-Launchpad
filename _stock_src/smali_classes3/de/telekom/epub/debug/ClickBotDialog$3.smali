.class Lde/telekom/epub/debug/ClickBotDialog$3;
.super Ljava/lang/Object;
.source "ClickBotDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/ClickBotDialog;->initClickerBot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/ClickBotDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/ClickBotDialog;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$3;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 85
    iget-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$3;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-virtual {p1}, Lde/telekom/epub/debug/ClickBotDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "csv (todo)"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
