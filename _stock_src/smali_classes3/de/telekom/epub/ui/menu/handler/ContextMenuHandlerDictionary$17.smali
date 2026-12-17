.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->handleDictionaryUpdate(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

.field final synthetic val$searchText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;)V
    .locals 0

    .line 1302
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->val$searchText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCheckIsFinished(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z)V"
        }
    .end annotation

    .line 1307
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$4002(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 1309
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_2

    .line 1311
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 1312
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isShouldShowUpdateDialog()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1313
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isSameForUpdate(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1314
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 1318
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 1323
    :goto_1
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;

    move-result-object p2

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;

    invoke-direct {v1, p0, p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17$1;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;ZLjava/util/List;)V

    invoke-virtual {p2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
