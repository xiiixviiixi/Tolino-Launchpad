.class Lde/telekom/epub/debug/ClickBotDialog$1;
.super Ljava/lang/Object;
.source "ClickBotDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/ClickBotDialog;->initCloseButton()V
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

    .line 33
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$1;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-virtual {p1}, Lde/telekom/epub/debug/ClickBotDialog;->cancel()V

    return-void
.end method
