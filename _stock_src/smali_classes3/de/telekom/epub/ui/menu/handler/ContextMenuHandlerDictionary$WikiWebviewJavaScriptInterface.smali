.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WikiWebviewJavaScriptInterface"
.end annotation


# instance fields
.field private numberOfWebviewColumns:I

.field private final screenWidth:I

.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;I)V
    .locals 0

    .line 457
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 453
    iput p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->numberOfWebviewColumns:I

    .line 458
    iput p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->screenWidth:I

    return-void
.end method


# virtual methods
.method public getnumberOfWebViewColumns()I
    .locals 1

    .line 463
    iget v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->numberOfWebviewColumns:I

    return v0
.end method

.method public resetNumberOfWebviewColumns()V
    .locals 1

    const/4 v0, 0x1

    .line 468
    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->numberOfWebviewColumns:I

    return-void
.end method

.method public setContentWidth(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 475
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 476
    invoke-static {}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setContentWidth("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 479
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 480
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_2

    .line 482
    div-int v0, p1, p2

    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->numberOfWebviewColumns:I

    .line 483
    rem-int/2addr p1, p2

    if-eqz p1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 484
    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->numberOfWebviewColumns:I

    .line 486
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 487
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface$1;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method
