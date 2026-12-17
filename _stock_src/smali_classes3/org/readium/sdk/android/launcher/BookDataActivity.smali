.class public Lorg/readium/sdk/android/launcher/BookDataActivity;
.super Landroid/app/Activity;
.source "BookDataActivity.java"

# interfaces
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# instance fields
.field private container:Lorg/readium/sdk/android/Container;

.field private context:Landroid/content/Context;

.field private m_SdkErrorHandler_Messages:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    return-void
.end method

.method static synthetic access$002(Lorg/readium/sdk/android/launcher/BookDataActivity;Ljava/util/Stack;)Ljava/util/Stack;
    .locals 0

    .line 45
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    return-object p1
.end method

.method static synthetic access$100(Lorg/readium/sdk/android/launcher/BookDataActivity;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/BookDataActivity;->popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    return-void
.end method

.method static synthetic access$200(Lorg/readium/sdk/android/launcher/BookDataActivity;)Landroid/content/Context;
    .locals 0

    .line 45
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lorg/readium/sdk/android/launcher/BookDataActivity;)Lorg/readium/sdk/android/Container;
    .locals 0

    .line 45
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    return-object p0
.end method

.method private initBookmark()V
    .locals 5

    .line 161
    invoke-static {}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getInstance()Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Container;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getBookmarks(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 162
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->bookmark:I

    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/launcher/BookDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 163
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bookmarks ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    new-array v0, v2, [Ljava/lang/Class;

    .line 166
    const-class v2, Lorg/readium/sdk/android/launcher/BookmarksActivity;

    aput-object v2, v0, v4

    .line 167
    invoke-direct {p0, v1, v3, v0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->setListViewContent(Landroid/widget/ListView;[Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method private initMetadata()V
    .locals 6

    .line 189
    sget v0, Lorg/readium/sdk/android/launcher/R$id;->metaData:I

    invoke-virtual {p0, v0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    .line 190
    sget v3, Lorg/readium/sdk/android/launcher/R$string;->metadata:I

    .line 191
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lorg/readium/sdk/android/launcher/R$string;->spine_items:I

    .line 192
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-array v1, v1, [Ljava/lang/Class;

    .line 194
    const-class v3, Lorg/readium/sdk/android/launcher/MetaDataActivity;

    aput-object v3, v1, v4

    const-class v3, Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    aput-object v3, v1, v5

    .line 197
    invoke-direct {p0, v0, v2, v1}, Lorg/readium/sdk/android/launcher/BookDataActivity;->setListViewContent(Landroid/widget/ListView;[Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method private initPageList()V
    .locals 9

    .line 171
    sget v0, Lorg/readium/sdk/android/launcher/R$id;->pageList:I

    invoke-virtual {p0, v0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    const/4 v1, 0x5

    new-array v2, v1, [Ljava/lang/String;

    .line 172
    sget v3, Lorg/readium/sdk/android/launcher/R$string;->list_of_figures:I

    .line 173
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lorg/readium/sdk/android/launcher/R$string;->list_of_illustrations:I

    .line 174
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget v3, Lorg/readium/sdk/android/launcher/R$string;->list_of_tables:I

    .line 175
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget v3, Lorg/readium/sdk/android/launcher/R$string;->page_list:I

    .line 176
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x3

    aput-object v3, v2, v7

    sget v3, Lorg/readium/sdk/android/launcher/R$string;->table_of_contents:I

    .line 177
    invoke-virtual {p0, v3}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v8, 0x4

    aput-object v3, v2, v8

    new-array v1, v1, [Ljava/lang/Class;

    .line 179
    const-class v3, Lorg/readium/sdk/android/launcher/ListOfFiguresActivity;

    aput-object v3, v1, v4

    const-class v3, Lorg/readium/sdk/android/launcher/ListOfIllustrationsActivity;

    aput-object v3, v1, v5

    const-class v3, Lorg/readium/sdk/android/launcher/ListOfTablesActivity;

    aput-object v3, v1, v6

    const-class v3, Lorg/readium/sdk/android/launcher/PageListActivity;

    aput-object v3, v1, v7

    const-class v3, Lorg/readium/sdk/android/launcher/TableOfContentsActivity;

    aput-object v3, v1, v8

    .line 185
    invoke-direct {p0, v0, v2, v1}, Lorg/readium/sdk/android/launcher/BookDataActivity;->setListViewContent(Landroid/widget/ListView;[Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method private popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 4

    .line 53
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    if-eqz v0, :cond_1

    .line 55
    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    .line 57
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    return-void

    .line 61
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 63
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "EPUB warning"

    .line 65
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 66
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v0, 0x0

    .line 68
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 70
    new-instance v2, Lorg/readium/sdk/android/launcher/BookDataActivity$1;

    invoke-direct {v2, p0, p2}, Lorg/readium/sdk/android/launcher/BookDataActivity$1;-><init>(Lorg/readium/sdk/android/launcher/BookDataActivity;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 80
    new-instance v2, Lorg/readium/sdk/android/launcher/BookDataActivity$2;

    invoke-direct {v2, p0}, Lorg/readium/sdk/android/launcher/BookDataActivity$2;-><init>(Lorg/readium/sdk/android/launcher/BookDataActivity;)V

    const-string v3, "Ignore"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 88
    new-instance v2, Lorg/readium/sdk/android/launcher/BookDataActivity$3;

    invoke-direct {v2, p0}, Lorg/readium/sdk/android/launcher/BookDataActivity$3;-><init>(Lorg/readium/sdk/android/launcher/BookDataActivity;)V

    const-string v3, "Ignore all"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 97
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 98
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 100
    new-instance v0, Lorg/readium/sdk/android/launcher/BookDataActivity$4;

    invoke-direct {v0, p0, p1, p2}, Lorg/readium/sdk/android/launcher/BookDataActivity$4;-><init>(Lorg/readium/sdk/android/launcher/BookDataActivity;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 109
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 112
    :cond_1
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    :goto_0
    return-void
.end method

.method private setListViewContent(Landroid/widget/ListView;[Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ListView;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 201
    new-instance v0, Lorg/readium/sdk/android/launcher/BookListAdapter;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v0, p0, p2}, Lorg/readium/sdk/android/launcher/BookListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 202
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 203
    new-instance p2, Lorg/readium/sdk/android/launcher/BookDataActivity$5;

    invoke-direct {p2, p0, p3}, Lorg/readium/sdk/android/launcher/BookDataActivity$5;-><init>(Lorg/readium/sdk/android/launcher/BookDataActivity;[Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 3

    .line 119
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SdkErrorHandler: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    const-string v2, "warning"

    goto :goto_0

    :cond_0
    const-string v2, "info"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 122
    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public onBackPressed()V
    .locals 3

    .line 238
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 239
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    if-eqz v0, :cond_0

    .line 240
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/launcher/ContainerHolder;->remove(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    .line 243
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->closeBook(Lorg/readium/sdk/android/Container;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 136
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 137
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCreate() getFlags():0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->book_data:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/BookDataActivity;->setContentView(I)V

    .line 140
    iput-object p0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->context:Landroid/content/Context;

    .line 141
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    if-ne v0, v1, :cond_0

    .line 143
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 147
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object v0

    const-string v1, "container_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    if-nez p1, :cond_0

    .line 149
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->finish()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 220
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 221
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume() getData():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 223
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->initInstance(Landroid/content/Context;)V

    .line 224
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    .line 225
    invoke-static {p0}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 226
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object v0

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    .line 227
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {v0, v1, v2}, Lorg/readium/sdk/android/launcher/ContainerHolder;->put(Ljava/lang/Long;Lorg/readium/sdk/android/Container;)Lorg/readium/sdk/android/Container;

    .line 228
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->setCachePath(Ljava/lang/String;)V

    .line 231
    :cond_0
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->initMetadata()V

    .line 232
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->initPageList()V

    .line 233
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/BookDataActivity;->initBookmark()V

    return-void
.end method
