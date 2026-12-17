.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->updateCheckIsFinished(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

.field final synthetic val$dictionariesToUpdate:Ljava/util/List;

.field final synthetic val$hasDictionaryUpdate:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;ZLjava/util/List;)V
    .locals 0

    .line 1323
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->val$hasDictionaryUpdate:Z

    iput-object p3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->val$dictionariesToUpdate:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1327
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->val$hasDictionaryUpdate:Z

    if-eqz v0, :cond_0

    .line 1328
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->val$dictionariesToUpdate:Ljava/util/List;

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1$1;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;-><init>(Landroid/app/Activity;Ljava/util/List;ZLde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OnResumeIfCanceledListener;)V

    .line 1337
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1338
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 1341
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v0, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;->this$1:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    iget-object v1, v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->val$searchText:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$4100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
