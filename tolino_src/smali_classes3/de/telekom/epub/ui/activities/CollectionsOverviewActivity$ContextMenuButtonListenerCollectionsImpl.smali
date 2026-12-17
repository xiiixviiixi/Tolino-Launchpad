.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonListenerCollectionsImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V
    .locals 0

    .line 152
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 0

    .line 152
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    return-void
.end method

.method private deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 1

    .line 214
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)V

    .line 216
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    return-void
.end method


# virtual methods
.method public onContentToBeRefreshed()V
    .locals 0

    return-void
.end method

.method public onPressedButtonContextMenuAddTitles(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 4

    .line 182
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDeliverables()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getItemCount()I

    move-result v1

    if-gt v0, v1, :cond_0

    .line 183
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const v0, 0x7f0e012d

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    goto :goto_0

    .line 185
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 187
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "##+finished+##"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOLEAN_IS_COLLECTION_FINISHED_READINGS"

    .line 188
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 190
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/16 v1, 0xc

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method public onPressedButtonContextMenuDelete(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 2

    .line 196
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCollectionDeleteInfo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;Lde/telekom/epub/business/beans/BeanCollections;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCollectionDeleteInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 206
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 209
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->deleteCollection(Lde/telekom/epub/business/beans/BeanCollections;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPressedButtonContextMenuDownloadAll(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 3

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->resetCurrentActionType()V

    .line 169
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getCollectionDownloadAbleContent(J)Ljava/util/List;

    move-result-object p1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startBulkAction(Ljava/util/List;IZ)V

    return-void
.end method

.method public onPressedButtonContextMenuRename(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 3

    .line 175
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const-class v2, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 176
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 177
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onPressedButtonContextMenuUploadAll(Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 3

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->resetCurrentActionType()V

    .line 162
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getCollectionUploadAbleContent(J)Ljava/util/List;

    move-result-object p1

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->this$0:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startBulkAction(Ljava/util/List;IZ)V

    return-void
.end method
