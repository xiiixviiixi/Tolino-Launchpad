.class Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForDeliverables.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$1;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    return-void
.end method

.method private onPressedAddToCollectionButton()V
    .locals 4

    .line 151
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v1

    const-class v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.action.PICK"

    .line 152
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 153
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 154
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v1

    const/16 v2, 0x162e

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private onPressedAddToCollectionFinishedReadingButton()Z
    .locals 2

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->addDeliverableToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    .line 119
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v1

    invoke-interface {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onContentToBeRefreshed()V

    return v0
.end method

.method private onPressedDownloadButton()V
    .locals 2

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private onPressedReadiumButton()V
    .locals 5

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v0

    if-nez v0, :cond_1

    .line 134
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 137
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v1

    const-string v2, "android.intent.action.VIEW"

    if-eqz v1, :cond_0

    .line 138
    new-instance v1, Landroid/content/Intent;

    iget-object v3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v3}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v3

    const-class v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {v1, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 139
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto :goto_0

    .line 142
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    iget-object v2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/business/types/DocumentType;->fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 145
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    const-string v0, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 131
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Kobo encryption not implememted yet!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private onPressedRemoveFromCollectionButton()V
    .locals 2

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/CollectionContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->removeDelivearbleFromCollection(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_0
    return-void
.end method

.method private onPressedRemoveFromCollectionFinishedReadingButton()V
    .locals 2

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 111
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollectionFinishedReadings(Ljava/util/List;)V

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onContentToBeRefreshed()V

    return-void
.end method

.method private onPressedRenewButton()V
    .locals 2

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private onPressedReturnButton()V
    .locals 17

    move-object/from16 v0, p0

    .line 181
    iget-object v1, v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v1

    const v2, 0x7f0e01b2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 182
    iget-object v1, v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v1

    const v2, 0x7f0e01b1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 183
    iget-object v1, v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v1

    const v2, 0x7f0e008e

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 185
    new-instance v11, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;

    invoke-direct {v11, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;)V

    .line 200
    iget-object v1, v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x0

    invoke-static/range {v3 .. v16}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/text/Spanned;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    .line 201
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private onPressedShareButton()V
    .locals 3

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;J)V

    return-void
.end method

.method private onPressedShowDetailsButton()V
    .locals 2

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuDetails(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private onPressedUnShareButton()V
    .locals 3

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharing;->unShare(Landroid/content/Context;J)V

    return-void
.end method

.method private onPressedHideFromHomeButton()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->toggleBook(J)Z

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onContentToBeRefreshed()V

    return-void
.end method

.method private onPressedUploadButton()V
    .locals 2

    .line 209
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->hideMenu()Z

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->resetCurrentActionType()V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 76
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startDeletionDialogs(Ljava/util/List;)V

    goto/16 :goto_0

    .line 79
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 80
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedReturnButton()V

    goto/16 :goto_0

    .line 81
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 82
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedRenewButton()V

    goto/16 :goto_0

    .line 83
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 84
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedShowDetailsButton()V

    goto/16 :goto_0

    .line 85
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedUploadButton()V

    goto/16 :goto_0

    .line 87
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedDownloadButton()V

    goto :goto_0

    .line 89
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$800(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedShareButton()V

    goto :goto_0

    .line 91
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$900(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_7

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedUnShareButton()V

    goto :goto_0

    .line 93
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_8

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedAddToCollectionButton()V

    goto :goto_0

    .line 95
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1100(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_9

    .line 96
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedRemoveFromCollectionButton()V

    goto :goto_0

    .line 97
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_a

    .line 98
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedAddToCollectionFinishedReadingButton()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/activities/BasicContentActivity;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showMarkAsFinishedHint()V

    goto :goto_0

    .line 102
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1300(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_b

    .line 103
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedRemoveFromCollectionFinishedReadingButton()V

    goto :goto_0

    .line 104
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1400(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :check_hide

    .line 105
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedReadiumButton()V

    goto :goto_0

    :check_hide
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1600(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_c

    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedHideFromHomeButton()V

    goto :goto_0

    :cond_c
    :goto_0
    return-void
.end method
