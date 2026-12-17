.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initCurrentPagingPosition()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 845
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 849
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v0

    const v1, 0x7f0e00bb

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 851
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->getnumberOfWebViewColumns()I

    move-result v1

    .line 852
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget v4, v4, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 853
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    .line 852
    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 855
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget v2, v2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    if-le v2, v6, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 856
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget v2, v2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    if-ge v2, v1, :cond_1

    const/4 v5, 0x1

    :cond_1
    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
