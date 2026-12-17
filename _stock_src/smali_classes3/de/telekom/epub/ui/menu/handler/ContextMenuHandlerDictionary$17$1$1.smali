.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;)V
    .locals 0

    .line 1329
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;->this$2:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dialogIsDismissedByCanceled()V
    .locals 2

    .line 1333
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;->this$2:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;->this$2:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->val$searchText:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$4100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;)V

    return-void
.end method
