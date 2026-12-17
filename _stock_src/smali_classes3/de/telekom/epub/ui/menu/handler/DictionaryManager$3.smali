.class Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;
.super Ljava/lang/Object;
.source "DictionaryManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/DictionaryManager;->backgroundUpdateDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field final synthetic val$initializedListener:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/DictionaryManager;Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;->this$0:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;->val$initializedListener:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;->this$0:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->access$000(Lde/telekom/epub/ui/menu/handler/DictionaryManager;)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/DictionaryManager$3;->val$initializedListener:Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;->onDictionaryInitialized()V

    return-void
.end method
