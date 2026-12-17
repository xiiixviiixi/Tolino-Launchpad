.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->onDictionaryInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;)V
    .locals 0

    .line 1129
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1133
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$cleanedQueryString:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    iget-boolean v2, v2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$isTranslationLookup:Z

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$3900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;Z)V

    .line 1134
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;->onDictionaryRequestFinished()V

    return-void
.end method
