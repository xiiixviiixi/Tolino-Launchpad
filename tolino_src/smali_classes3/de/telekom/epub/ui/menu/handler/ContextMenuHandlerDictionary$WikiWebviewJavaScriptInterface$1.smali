.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->setContentWidth(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 491
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method
