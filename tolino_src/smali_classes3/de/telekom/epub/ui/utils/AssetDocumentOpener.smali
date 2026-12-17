.class public Lde/telekom/epub/ui/utils/AssetDocumentOpener;
.super Ljava/lang/Object;
.source "AssetDocumentOpener.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static openOpenSourceLicencesDocument(Landroid/content/Context;)V
    .locals 3

    .line 36
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    const-string v1, "licenses.epub"

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2}, Lde/telekom/epub/ui/utils/AssetDocumentOpener;->startReader(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/business/types/DocumentType;Z)V

    return-void
.end method

.method public static startReader(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/business/types/DocumentType;Z)V
    .locals 9

    const-string v0, "files"

    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 50
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    .line 51
    invoke-virtual {v2}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v2

    const/4 v4, 0x1

    .line 52
    invoke-static {v4}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v4

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-lez v7, :cond_0

    .line 53
    new-instance p2, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    invoke-direct {p2, v2, v3, p1}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;-><init>(JLjava/lang/String;)V

    invoke-static {p2, p0, v6}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    .line 54
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    return-void

    :cond_0
    const-string v4, ".png"

    .line 67
    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x0

    const-string v5, "."

    .line 68
    invoke-virtual {p1, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object v4, p1

    .line 71
    :goto_0
    new-instance v5, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v4, v7, v2

    if-eqz v4, :cond_2

    .line 75
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 81
    invoke-static {p1, v5}, Lde/telekom/epub/utils/Utils;->copyInputStreamToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 83
    invoke-static {v6, p0, v6}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :catch_0
    move-exception p1

    .line 77
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 78
    invoke-static {v6, p0, v6}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    .line 87
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 88
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/business/types/DocumentType;Z)V

    return-void

    :catch_1
    move-exception p0

    .line 62
    invoke-static {p0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    return-void

    :catch_2
    move-exception p0

    .line 58
    invoke-static {p0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    return-void
.end method
