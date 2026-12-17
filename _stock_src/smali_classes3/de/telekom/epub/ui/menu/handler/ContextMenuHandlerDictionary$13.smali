.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->onDictionaryButtonClicked(Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

.field final synthetic val$cleanedQueryString:Ljava/lang/String;

.field final synthetic val$isTranslationLookup:Z

.field final synthetic val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 0

    .line 1125
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$cleanedQueryString:Ljava/lang/String;

    iput-boolean p3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$isTranslationLookup:Z

    iput-object p4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDictionaryInitialized()V
    .locals 2

    .line 1129
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13$1;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
