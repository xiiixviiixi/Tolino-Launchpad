.class public Lde/telekom/epub/ui/activities/OpenExternalFileActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "OpenExternalFileActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;,
        Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;,
        Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;,
        Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;
    }
.end annotation


# static fields
.field private static final RETRY_ACSM_DOWNLOAD:I = 0x1

.field private static final TAG:Ljava/lang/String;

.field private static final TEMP_ACSM_FILENAME:Ljava/lang/String; = "temp.acsm"


# instance fields
.field private beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

.field private downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

.field private loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

.field private pathToExternalFile:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 543
    const-class v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    const/4 v0, 0x0

    .line 547
    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->pathToExternalFile:Ljava/lang/String;

    .line 548
    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 62
    sget-object v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleAcsmFile(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;
    .locals 0

    .line 62
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;JZ)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleOpen(JZ)V

    return-void
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->prepareDeliverableAndOpenViewerAsync(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->isAcsmFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showOpenFailedDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method private getFileName(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "de.telekom.epub.intent.EXTRA_CONTENT_DISPOSITION_HEADER_VALUE"

    .line 767
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 768
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "/"

    .line 770
    invoke-virtual {p3, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    add-int/2addr p1, v2

    invoke-virtual {p3, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p3, "?"

    .line 772
    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_1
    if-eqz p2, :cond_c

    .line 775
    sget-object p3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$5;->$SwitchMap$de$telekom$epub$business$types$DocumentType:[I

    invoke-static {p2}, Lde/telekom/epub/business/types/DocumentType;->fromMimeType(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v0

    aget p3, p3, v0

    const-string v0, "."

    if-eq p3, v2, :cond_a

    const/4 v3, 0x2

    if-eq p3, v3, :cond_8

    const/4 v3, 0x3

    if-eq p3, v3, :cond_6

    const/4 v3, 0x4

    if-eq p3, v3, :cond_4

    const/4 v3, 0x5

    if-eq p3, v3, :cond_2

    goto/16 :goto_1

    .line 793
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    goto/16 :goto_1

    :cond_3
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    .line 794
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 789
    :cond_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto/16 :goto_1

    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    .line 790
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 785
    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    goto/16 :goto_1

    :cond_7
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    .line 786
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 781
    :cond_8
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_9

    goto :goto_1

    :cond_9
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    .line 782
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 777
    :cond_a
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_b

    goto :goto_1

    :cond_b
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    .line 778
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_c
    :goto_1
    if-eqz p2, :cond_d

    .line 800
    sget-object p3, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {p3}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_2

    :cond_d
    const/4 v2, 0x0

    :goto_2
    if-eqz v2, :cond_e

    const-string p1, "temp.acsm"

    :cond_e
    return-object p1
.end method

.method private handleAcsmFile(Ljava/lang/String;Z)V
    .locals 1

    .line 578
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->pathToExternalFile:Ljava/lang/String;

    .line 579
    new-instance v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Z)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private handleOpen(JZ)V
    .locals 2

    .line 606
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 607
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 610
    :cond_0
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$2;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;JZ)V

    invoke-static {p0, v0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    goto :goto_1

    .line 608
    :cond_1
    :goto_0
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :goto_1
    return-void
.end method

.method private isAcsmFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 808
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ".acsm"

    .line 809
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    sget-object p1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    .line 810
    invoke-virtual {p1}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private prepareDeliverableAndOpenViewerAsync(Ljava/lang/String;Z)V
    .locals 8

    if-eqz p1, :cond_3

    const-string v0, ""

    .line 918
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "file://"

    .line 919
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    .line 920
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 923
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->isValide()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 924
    new-instance v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    .line 925
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->deliverableId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 926
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->coverURL:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setScaledcoverUrl(Ljava/lang/String;)V

    .line 927
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->coverURL:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFrontcoverUrl(Ljava/lang/String;)V

    .line 928
    sget-object v3, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPublishingType(Lde/telekom/epub/business/types/PublishingType;)V

    .line 930
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-boolean v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->updateHiddenDeliverableOnly:Z

    if-eqz v3, :cond_2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-wide v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->pkDeliverableHidden:J

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_2

    .line 931
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "contentPath"

    .line 932
    invoke-virtual {p2, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "hidden"

    invoke-virtual {p2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 934
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-wide v3, v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->pkDeliverableHidden:J

    invoke-virtual {v1, p2, v3, v4}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    .line 935
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 936
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iget-wide p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->pkDeliverableHidden:J

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPrimaryKey(J)V

    .line 937
    new-instance p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    invoke-direct {p1, p0, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void

    :cond_1
    move-object v0, v2

    :cond_2
    const/4 v3, 0x1

    .line 941
    invoke-virtual {p0, v3, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showProgressDialog(ZZ)V

    .line 942
    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;)V

    invoke-static {p1, p2, v0, v1}, Lde/telekom/epub/business/ContentFacade;->addEdataLocallyAsync(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    goto :goto_0

    .line 945
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    const p1, 0x2000002

    .line 946
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showDialog(I)V

    .line 947
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    :cond_4
    :goto_0
    return-void
.end method

.method private showOpenFailedDialog(Ljava/lang/Throwable;)V
    .locals 2

    .line 954
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 955
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->hideProgressDialog()V

    .line 956
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 957
    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$4;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)V

    invoke-static {p1, p0, v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 964
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 966
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    const p1, 0x2000002

    .line 967
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showDialog(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08046a

    return v0
.end method

.method public handleIntent(Landroid/content/Intent;)V
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const/4 v8, 0x0

    if-eqz v7, :cond_11

    .line 650
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 651
    sget-object v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "incoming intent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    sget-object v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "de.telekom.epub.intent.ACTION_OPEN_EXTRACT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v0, :cond_6

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_DOWNLOAD_URL"

    .line 662
    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 663
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_COVER_URL"

    .line 664
    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 665
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_PURCHASE_URL"

    .line 666
    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 667
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_DELIVERABLE_ID"

    .line 668
    invoke-virtual {v7, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 669
    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 670
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, v5}, Lde/telekom/epub/persistence/db/DbHelper;->getPkDeliverable(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/16 v0, -0x1

    cmp-long v2, v12, v0

    if-eqz v2, :cond_3

    .line 673
    invoke-static {v12, v13}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 674
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v1, v2, :cond_2

    .line 675
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 676
    invoke-direct {v6, v12, v13, v9}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleOpen(JZ)V

    return-void

    :cond_1
    const/4 v14, 0x1

    goto :goto_0

    .line 681
    :cond_2
    invoke-direct {v6, v12, v13, v10}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleOpen(JZ)V

    return-void

    :cond_3
    const/4 v14, 0x0

    .line 686
    :goto_0
    new-instance v15, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object v2, v11

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v15, v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    .line 687
    invoke-virtual {v15}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->isValide()Z

    move-result v0

    if-nez v0, :cond_4

    .line 688
    invoke-direct {v6, v8}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showOpenFailedDialog(Ljava/lang/Throwable;)V

    return-void

    :cond_4
    if-eqz v14, :cond_5

    .line 692
    iget-object v0, v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iput-wide v12, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->pkDeliverableHidden:J

    .line 693
    iget-object v0, v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->beanExtract:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;

    iput-boolean v14, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$BeanExtract;->updateHiddenDeliverableOnly:Z

    .line 699
    :cond_5
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    const v1, 0x7f0e036c

    .line 701
    invoke-virtual {v6, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0e036e

    .line 702
    invoke-virtual {v6, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    move-object v2, v11

    move-object v13, v2

    const/4 v12, 0x0

    move-object v11, v8

    goto :goto_1

    .line 708
    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v0

    .line 709
    invoke-static {v0}, Lde/telekom/epub/business/types/DocumentType;->fromMimeType(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/types/DocumentType;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 712
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v11

    .line 713
    invoke-static {v11}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 714
    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    const v4, 0x7f0e036b

    .line 715
    invoke-virtual {v6, v4}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e036d

    .line 716
    invoke-virtual {v6, v5}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    move v12, v1

    move-object v1, v4

    move-object v13, v11

    move-object v11, v0

    move-object v0, v3

    :goto_1
    if-eqz v2, :cond_10

    const-string v3, ""

    .line 719
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_10

    .line 720
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "http://"

    .line 721
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    const-string v15, "https://"

    if-nez v14, :cond_7

    invoke-virtual {v2, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_7

    const-string v14, ".acsm"

    .line 722
    invoke-virtual {v3, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 723
    invoke-direct {v6, v2, v10}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleAcsmFile(Ljava/lang/String;Z)V

    goto/16 :goto_4

    .line 725
    :cond_7
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v2, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_2

    .line 754
    :cond_8
    invoke-direct {v6, v2, v9}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->prepareDeliverableAndOpenViewerAsync(Ljava/lang/String;Z)V

    goto/16 :goto_4

    .line 726
    :cond_9
    :goto_2
    iget-object v3, v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v3, :cond_a

    return-void

    .line 729
    :cond_a
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_b

    .line 730
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 732
    :cond_b
    invoke-direct {v6, v7, v11, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getFileName(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 735
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 737
    sget-boolean v3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v3, :cond_c

    .line 738
    sget-object v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "about to download file: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    sget-object v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "local destination: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c
    const-string v3, "?"

    .line 741
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 742
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v10, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_d
    move-object v9, v0

    .line 744
    invoke-direct {v6, v2, v11}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->isAcsmFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    xor-int/lit8 v3, v2, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_e

    move-object v10, v8

    goto :goto_3

    :cond_e
    move-object v10, v1

    :goto_3
    move-object/from16 v0, p0

    move v1, v2

    move v2, v3

    move-object v3, v4

    move-object v4, v10

    .line 745
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "de.telekom.epub.intent.EXTRA_COOKIE_HEADER_VALUE"

    .line 748
    invoke-virtual {v7, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 749
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 751
    :cond_f
    new-instance v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-direct {v0, v6, v9, v11}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v13, v9, v0, v8, v12}, Lde/telekom/epub/business/ContentFacade;->downloadFile(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/lang/String;Z)Lde/telekom/epub/business/CommandCallBean;

    move-result-object v0

    iput-object v0, v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    goto :goto_4

    .line 758
    :cond_10
    invoke-direct {v6, v8}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showOpenFailedDialog(Ljava/lang/Throwable;)V

    goto :goto_4

    .line 761
    :cond_11
    invoke-direct {v6, v8}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showOpenFailedDialog(Ljava/lang/Throwable;)V

    :goto_4
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 815
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 816
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->pathToExternalFile:Ljava/lang/String;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 817
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleAcsmFile(Ljava/lang/String;Z)V

    goto :goto_0

    .line 819
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 829
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00f5

    .line 830
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->setContentView(I)V

    .line 832
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/CommandCallBean;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 833
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 10

    .line 842
    new-instance v9, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$3;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$3;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)V

    const v0, 0x2000002

    if-eq p1, v0, :cond_0

    .line 863
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    :cond_0
    const p1, 0x7f0e01b6

    .line 855
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const p1, 0x7f0e019d

    .line 856
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const p1, 0x7f0e0181

    .line 857
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v0, p0

    move-object v6, v9

    .line 858
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onPause()V
    .locals 1

    .line 553
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    .line 554
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 555
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 556
    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 2

    .line 872
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 873
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    .line 874
    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 876
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_1

    .line 877
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    .line 878
    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 880
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .locals 1

    .line 889
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object v0
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 898
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 907
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method
