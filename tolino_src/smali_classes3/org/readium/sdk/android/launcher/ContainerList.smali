.class public Lorg/readium/sdk/android/launcher/ContainerList;
.super Landroid/app/Activity;
.source "ContainerList.java"

# interfaces
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;
    }
.end annotation


# instance fields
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

.field private final testPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "epubtest"

    .line 73
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->testPath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 138
    iput-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/ContainerList;)Landroid/content/Context;
    .locals 0

    .line 56
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$102(Lorg/readium/sdk/android/launcher/ContainerList;Ljava/util/Stack;)Ljava/util/Stack;
    .locals 0

    .line 56
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    return-object p1
.end method

.method static synthetic access$200(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/ContainerList;->popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    return-void
.end method

.method private getInnerBooks()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 222
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 223
    new-instance v2, Ljava/io/File;

    const-string v3, "epubtest"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 224
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 225
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 227
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 228
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 229
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 230
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x5

    if-le v5, v6, :cond_0

    .line 231
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, ".epub"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 233
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v5, "books"

    .line 234
    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 239
    :cond_1
    new-instance v1, Lorg/readium/sdk/android/launcher/ContainerList$6;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/ContainerList$6;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private popSdkErrorHandlerMessage(Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V
    .locals 3

    .line 143
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    if-eqz v0, :cond_1

    .line 145
    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    .line 146
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    .line 147
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    return-void

    .line 151
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 153
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "EPUB warning"

    .line 155
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 156
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v0, 0x0

    .line 158
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 160
    new-instance v2, Lorg/readium/sdk/android/launcher/ContainerList$2;

    invoke-direct {v2, p0, p2}, Lorg/readium/sdk/android/launcher/ContainerList$2;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 170
    new-instance v2, Lorg/readium/sdk/android/launcher/ContainerList$3;

    invoke-direct {v2, p0, p1, p2}, Lorg/readium/sdk/android/launcher/ContainerList$3;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    .line 179
    new-instance p1, Lorg/readium/sdk/android/launcher/ContainerList$4;

    invoke-direct {p1, p0}, Lorg/readium/sdk/android/launcher/ContainerList$4;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;)V

    const-string p2, "Ignore"

    invoke-virtual {v1, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 187
    new-instance p1, Lorg/readium/sdk/android/launcher/ContainerList$5;

    invoke-direct {p1, p0}, Lorg/readium/sdk/android/launcher/ContainerList$5;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;)V

    const-string p2, "Ignore all"

    invoke-virtual {v1, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 196
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 197
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 199
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    goto :goto_0

    .line 202
    :cond_1
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;->done()V

    :goto_0
    return-void
.end method


# virtual methods
.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 3

    .line 209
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

    .line 211
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->m_SdkErrorHandler_Messages:Ljava/util/Stack;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 212
    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 77
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 78
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->container_list:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/ContainerList;->setContentView(I)V

    .line 79
    iput-object p0, p0, Lorg/readium/sdk/android/launcher/ContainerList;->context:Landroid/content/Context;

    .line 80
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/ContainerList;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->initInstance(Landroid/content/Context;)V

    .line 81
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->containerList:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/ContainerList;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 83
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/ContainerList;->getInnerBooks()Ljava/util/List;

    move-result-object v0

    .line 85
    new-instance v1, Lorg/readium/sdk/android/launcher/BookListAdapter;

    invoke-direct {v1, p0, v0}, Lorg/readium/sdk/android/launcher/BookListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 86
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 88
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/ContainerList;->context:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "epubtest"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/ is empty, copy epub3 test file first please."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 89
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 94
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 97
    :cond_0
    new-instance v1, Lorg/readium/sdk/android/launcher/ContainerList$1;

    invoke-direct {v1, p0, v0}, Lorg/readium/sdk/android/launcher/ContainerList$1;-><init>(Lorg/readium/sdk/android/launcher/ContainerList;Ljava/util/List;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 135
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/ContainerList;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/readium/sdk/android/EPub3;->setCachePath(Ljava/lang/String;)V

    return-void
.end method
