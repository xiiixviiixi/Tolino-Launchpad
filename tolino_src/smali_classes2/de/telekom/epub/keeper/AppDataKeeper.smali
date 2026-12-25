.class public final Lde/telekom/epub/keeper/AppDataKeeper;
.super Ljava/lang/Object;
.source "AppDataKeeper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;
    }
.end annotation


# static fields
.field private static final BACKUP_FOLDER:Ljava/lang/String; = "backup"

.field private static final CLEANUP_GRACE_MS:J = 0x2bf20L

.field private static final CLEANUP_IDLE_MS:J = 0x4e20L

.field private static final INFO_FILE:Ljava/lang/String; = "keeper.info"

.field private static final KEY_FIRST_TIME_USAGE:Ljava/lang/String; = "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

.field private static final LOCK:Ljava/lang/Object;

.field private static final PREFS_NAME:Ljava/lang/String; = "ePub"

.field private static final SD_FOLDER:Ljava/lang/String; = ".tolino_launcher"

.field private static final STATE_FILE:Ljava/lang/String; = "keeper.state"

.field private static final TAG:Ljava/lang/String; = "TOLINO_KEEPER"

.field private static final WORKER_INTERVAL_MS:J = 0x3a98L

.field private static sBackupRequested:Z

.field private static volatile sCleanupDone:Z

.field private static sNextCleanupAt:J

.field private static volatile sStartAt:J

.field private static sStarted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 53
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    .line 54
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/keeper/AppDataKeeper;->sStarted:Z

    .line 55
    sput-boolean v0, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    .line 56
    sput-boolean v0, Lde/telekom/epub/keeper/AppDataKeeper;->sCleanupDone:Z

    .line 57
    const-wide/16 v0, 0x0

    sput-wide v0, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    .line 58
    sput-wide v0, Lde/telekom/epub/keeper/AppDataKeeper;->sNextCleanupAt:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;)V
    .registers 1

    .line 40
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->workerLoop(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$200()V
    .registers 0

    .line 40
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->requestBackup()V

    return-void
.end method

.method private static addContentPath(Ljava/lang/String;Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 769
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_26

    .line 772
    :cond_9
    nop

    .line 773
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 774
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 777
    :cond_17
    :try_start_17
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_20} :catch_21

    .line 779
    goto :goto_22

    .line 778
    :catch_21
    move-exception v0

    .line 780
    :goto_22
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 781
    return-void

    .line 770
    :cond_26
    :goto_26
    return-void
.end method

.method private static addCoverUrl(Ljava/lang/String;Ljava/util/Set;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 747
    if-eqz p0, :cond_c5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_c5

    .line 750
    :cond_a
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_89

    const-string v0, "file:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_89

    .line 759
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 760
    const-string v0, "?size="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c4

    .line 761
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?size=WS-B04"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 762
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?size=WS-M04"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 763
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "?size=WS-P04"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_c4

    .line 751
    :cond_89
    :goto_89
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 752
    if-ltz v0, :cond_a0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_a0

    .line 753
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 755
    :cond_a0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 756
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b8

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 757
    :cond_b8
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 758
    nop

    .line 766
    :cond_c4
    :goto_c4
    return-void

    .line 748
    :cond_c5
    :goto_c5
    return-void
.end method

.method private static addId(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 736
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2e

    .line 739
    :cond_9
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 740
    const-string v0, "[^\\w-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 741
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 742
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 743
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 744
    return-void

    .line 737
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static backupDir()Ljava/io/File;
    .registers 4

    .line 223
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, ".tolino_launcher"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static backupNow(Landroid/content/Context;)V
    .registers 17

    .line 377
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 378
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->backupDir()Ljava/io/File;

    move-result-object v1

    .line 379
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 380
    return-void

    .line 382
    :cond_1c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 383
    const-string v3, "shared_prefs"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 384
    const-string v3, "databases"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    const-string v3, "files"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 386
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 387
    const/4 v4, 0x0

    if-eqz v3, :cond_59

    .line 388
    array-length v5, v3

    const/4 v6, 0x0

    :goto_39
    if-ge v6, v5, :cond_59

    aget-object v7, v3, v6

    .line 389
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_56

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "app_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_56

    .line 390
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    :cond_56
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 394
    :cond_59
    invoke-static {v1}, Lde/telekom/epub/keeper/AppDataKeeper;->readState(Ljava/io/File;)Ljava/util/Map;

    move-result-object v3

    .line 395
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 396
    nop

    .line 397
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_67
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/String;

    .line 398
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 399
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_9a

    .line 400
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 401
    new-instance v15, Ljava/util/HashSet;

    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    .line 402
    const-string v9, ""

    const/4 v14, 0x1

    move-object v8, v6

    move-object v11, v15

    move-object v12, v3

    move-object v13, v5

    invoke-static/range {v7 .. v14}, Lde/telekom/epub/keeper/AppDataKeeper;->mirrorTree(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Z)I

    move-result v7

    add-int/2addr v4, v7

    .line 403
    const-string v7, ""

    invoke-static {v6, v7, v15}, Lde/telekom/epub/keeper/AppDataKeeper;->pruneTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 405
    :cond_9a
    goto :goto_67

    .line 406
    :cond_9b
    invoke-interface {v5, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a4

    .line 407
    invoke-static {v1, v5}, Lde/telekom/epub/keeper/AppDataKeeper;->writeState(Ljava/io/File;Ljava/util/Map;)V

    .line 409
    :cond_a4
    if-gtz v4, :cond_b3

    new-instance v0, Ljava/io/File;

    const-string v2, "keeper.info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b8

    .line 410
    :cond_b3
    move-object/from16 v0, p0

    invoke-static {v1, v0}, Lde/telekom/epub/keeper/AppDataKeeper;->writeInfo(Ljava/io/File;Landroid/content/Context;)V

    .line 412
    :cond_b8
    if-lez v4, :cond_d8

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "backup updated: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " files"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_KEEPER"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    :cond_d8
    return-void
.end method

.method private static cleanContentDir(Ljava/io/File;Ljava/util/Set;J)[J
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;J)[J"
        }
    .end annotation

    .line 818
    nop

    .line 819
    nop

    .line 820
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 821
    const/4 v2, 0x3

    if-nez v1, :cond_f

    .line 822
    new-array v0, v2, [J

    fill-array-data v0, :array_64

    return-object v0

    .line 824
    :cond_f
    array-length v3, v1

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-wide v7, v5

    const/4 v9, 0x0

    :goto_15
    if-ge v9, v3, :cond_56

    aget-object v10, v1, v9

    .line 825
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_22

    .line 826
    move-object/from16 v11, p1

    goto :goto_53

    .line 828
    :cond_22
    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v11, p2, v11

    const-wide/32 v13, 0x2bf20

    cmp-long v0, v11, v13

    if-gtz v0, :cond_32

    .line 829
    move-object/from16 v11, p1

    goto :goto_53

    .line 833
    :cond_32
    :try_start_32
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_36} :catch_37

    .line 836
    goto :goto_3c

    .line 834
    :catch_37
    move-exception v0

    .line 835
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 837
    :goto_3c
    move-object/from16 v11, p1

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 838
    goto :goto_53

    .line 840
    :cond_45
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v12

    .line 841
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 842
    const-wide/16 v14, 0x1

    add-long/2addr v5, v14

    .line 843
    add-long/2addr v7, v12

    .line 824
    :cond_53
    :goto_53
    add-int/lit8 v9, v9, 0x1

    goto :goto_15

    .line 846
    :cond_56
    new-array v0, v2, [J

    array-length v1, v1

    int-to-long v1, v1

    aput-wide v1, v0, v4

    const/4 v1, 0x1

    aput-wide v5, v0, v1

    const/4 v1, 0x2

    aput-wide v7, v0, v1

    return-object v0

    nop

    :array_64
    .array-data 8
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static cleanNamedDir(Ljava/io/File;Ljava/util/Set;JZ)[J
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;JZ)[J"
        }
    .end annotation

    .line 788
    nop

    .line 789
    nop

    .line 790
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 791
    const/4 v1, 0x3

    if-nez v0, :cond_f

    .line 792
    new-array v0, v1, [J

    fill-array-data v0, :array_64

    return-object v0

    .line 794
    :cond_f
    array-length v2, v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v6, v4

    const/4 v8, 0x0

    :goto_15
    if-ge v8, v2, :cond_57

    aget-object v9, v0, v8

    .line 795
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-nez v10, :cond_22

    .line 796
    move-object/from16 v11, p1

    goto :goto_54

    .line 798
    :cond_22
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 799
    move-object/from16 v11, p1

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2f

    .line 800
    goto :goto_54

    .line 802
    :cond_2f
    if-eqz p4, :cond_38

    invoke-static {v10}, Lde/telekom/epub/keeper/AppDataKeeper;->isNumericName(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_38

    .line 803
    goto :goto_54

    .line 805
    :cond_38
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    sub-long v12, p2, v12

    const-wide/32 v14, 0x2bf20

    cmp-long v10, v12, v14

    if-gtz v10, :cond_46

    .line 806
    goto :goto_54

    .line 808
    :cond_46
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    .line 809
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    move-result v9

    if-eqz v9, :cond_54

    .line 810
    const-wide/16 v9, 0x1

    add-long/2addr v4, v9

    .line 811
    add-long/2addr v6, v12

    .line 794
    :cond_54
    :goto_54
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    .line 814
    :cond_57
    new-array v1, v1, [J

    array-length v0, v0

    int-to-long v8, v0

    aput-wide v8, v1, v3

    const/4 v0, 0x1

    aput-wide v4, v1, v0

    const/4 v0, 0x2

    aput-wide v6, v1, v0

    return-object v1

    :array_64
    .array-data 8
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static cleanupCaches(Landroid/content/Context;)Z
    .registers 14

    .line 682
    const-string v0, "TOLINO_KEEPER"

    const-string v1, "pageplace.db"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 683
    const/4 v1, 0x0

    if-eqz p0, :cond_14c

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_14c

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_1d

    goto/16 :goto_14c

    .line 686
    :cond_1d
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 687
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 688
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 689
    nop

    .line 690
    nop

    .line 692
    const/4 v5, 0x0

    :try_start_2f
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v6, 0x1

    invoke-static {p0, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_38
    .catchall {:try_start_2f .. :try_end_38} :catchall_114

    .line 693
    :try_start_38
    const-string v7, "SELECT deliverableId, frontCoverUrl, scaledCoverUrl, contentPath FROM deliverables"

    invoke-virtual {p0, v7, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_110

    .line 694
    :goto_3e
    :try_start_3e
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    const/4 v9, 0x2

    if-eqz v8, :cond_83

    .line 695
    invoke-interface {v7, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_4d

    move-object v8, v5

    goto :goto_51

    :cond_4d
    invoke-interface {v7, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 696
    :goto_51
    invoke-interface {v7, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v10

    if-eqz v10, :cond_59

    move-object v10, v5

    goto :goto_5d

    :cond_59
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 697
    :goto_5d
    invoke-interface {v7, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v11

    if-eqz v11, :cond_65

    move-object v9, v5

    goto :goto_69

    :cond_65
    invoke-interface {v7, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 698
    :goto_69
    const/4 v11, 0x3

    invoke-interface {v7, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v12

    if-eqz v12, :cond_72

    move-object v11, v5

    goto :goto_76

    :cond_72
    invoke-interface {v7, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 699
    :goto_76
    invoke-static {v8, v2, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addId(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    .line 700
    invoke-static {v10, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addCoverUrl(Ljava/lang/String;Ljava/util/Set;)V

    .line 701
    invoke-static {v9, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addCoverUrl(Ljava/lang/String;Ljava/util/Set;)V

    .line 702
    invoke-static {v11, v4}, Lde/telekom/epub/keeper/AppDataKeeper;->addContentPath(Ljava/lang/String;Ljava/util/Set;)V
    :try_end_82
    .catchall {:try_start_3e .. :try_end_82} :catchall_10e

    .line 703
    goto :goto_3e

    .line 708
    :cond_83
    if-eqz v7, :cond_8a

    .line 710
    :try_start_85
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    .line 712
    goto :goto_8a

    .line 711
    :catchall_89
    move-exception v5

    .line 714
    :cond_8a
    :goto_8a
    if-eqz p0, :cond_92

    .line 716
    :try_start_8c
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_90

    .line 718
    :goto_8f
    goto :goto_92

    .line 717
    :catchall_90
    move-exception p0

    goto :goto_8f

    .line 722
    :cond_92
    :goto_92
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    const-string v7, ".tolino"

    invoke-direct {p0, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 723
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 725
    new-instance v5, Ljava/io/File;

    const-string v10, "cover_images_original"

    invoke-direct {v5, p0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v2, v7, v8, v1}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanNamedDir(Ljava/io/File;Ljava/util/Set;JZ)[J

    move-result-object v1

    .line 726
    new-instance v2, Ljava/io/File;

    const-string v5, "cover_images"

    invoke-direct {v2, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v7, v8, v6}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanNamedDir(Ljava/io/File;Ljava/util/Set;JZ)[J

    move-result-object v2

    .line 727
    new-instance v3, Ljava/io/File;

    const-string v5, "epub"

    invoke-direct {v3, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4, v7, v8}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanContentDir(Ljava/io/File;Ljava/util/Set;J)[J

    move-result-object p0

    .line 729
    aget-wide v3, v1, v9

    aget-wide v7, v2, v9

    add-long/2addr v3, v7

    aget-wide v7, p0, v9

    add-long/2addr v3, v7

    .line 730
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cleanup done: original="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-wide v7, v1, v6

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", covers="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-wide v7, v2, v6

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", epub="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-wide v7, p0, v6

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", freed="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-wide/16 v1, 0x400

    div-long/2addr v3, v1

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " KB"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    return v6

    .line 704
    :catchall_10e
    move-exception v2

    goto :goto_112

    :catchall_110
    move-exception v2

    move-object v7, v5

    :goto_112
    move-object v5, p0

    goto :goto_116

    :catchall_114
    move-exception v2

    move-object v7, v5

    .line 705
    :goto_116
    :try_start_116
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cleanup skipped (db busy or missing): "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12c
    .catchall {:try_start_116 .. :try_end_12c} :catchall_13c

    .line 706
    nop

    .line 708
    if-eqz v7, :cond_134

    .line 710
    :try_start_12f
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_132
    .catchall {:try_start_12f .. :try_end_132} :catchall_133

    .line 712
    goto :goto_134

    .line 711
    :catchall_133
    move-exception p0

    .line 714
    :cond_134
    :goto_134
    if-eqz v5, :cond_13b

    .line 716
    :try_start_136
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_139
    .catchall {:try_start_136 .. :try_end_139} :catchall_13a

    .line 718
    goto :goto_13b

    .line 717
    :catchall_13a
    move-exception p0

    .line 706
    :cond_13b
    :goto_13b
    return v1

    .line 708
    :catchall_13c
    move-exception p0

    if-eqz v7, :cond_144

    .line 710
    :try_start_13f
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_143

    .line 712
    goto :goto_144

    .line 711
    :catchall_143
    move-exception v0

    .line 714
    :cond_144
    :goto_144
    if-eqz v5, :cond_14b

    .line 716
    :try_start_146
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_14a

    .line 718
    goto :goto_14b

    .line 717
    :catchall_14a
    move-exception v0

    .line 720
    :cond_14b
    :goto_14b
    throw p0

    .line 684
    :cond_14c
    :goto_14c
    return v1
.end method

.method private static copyRaw(Ljava/io/File;Ljava/io/File;)Z
    .registers 13

    .line 317
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 318
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f

    .line 319
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 321
    :cond_f
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 322
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 323
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    .line 324
    nop

    .line 325
    nop

    .line 327
    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_37
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3c} :catch_8d

    .line 328
    :try_start_3c
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_41} :catch_8b

    .line 329
    const v9, 0x8000

    :try_start_44
    new-array v9, v9, [B

    .line 331
    :goto_46
    invoke-virtual {v7, v9}, Ljava/io/FileInputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_50

    .line 332
    invoke-virtual {v8, v9, v5, v10}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_46

    .line 334
    :cond_50
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    .line 335
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_56} :catch_88

    .line 336
    nop

    .line 337
    :try_start_57
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5a} :catch_8b

    .line 338
    nop

    .line 340
    :try_start_5b
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v9, v7, v1

    if-nez v9, :cond_84

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    cmp-long v7, v1, v3

    if-eqz v7, :cond_6c

    goto :goto_84

    .line 344
    :cond_6c
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_75

    .line 345
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 347
    :cond_75
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_7f

    .line 348
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 349
    return v5

    .line 351
    :cond_7f
    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setLastModified(J)Z

    .line 352
    const/4 p0, 0x1

    return p0

    .line 341
    :cond_84
    :goto_84
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_87} :catch_8d

    .line 342
    return v5

    .line 353
    :catch_88
    move-exception p1

    move-object v6, v8

    goto :goto_8f

    :catch_8b
    move-exception p1

    goto :goto_8f

    :catch_8d
    move-exception p1

    move-object v7, v6

    .line 354
    :goto_8f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "copy failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ": "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_KEEPER"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    if-eqz v6, :cond_bc

    .line 357
    :try_start_b7
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_ba} :catch_bb

    .line 359
    goto :goto_bc

    .line 358
    :catch_bb
    move-exception p0

    .line 361
    :cond_bc
    :goto_bc
    if-eqz v7, :cond_c3

    .line 363
    :try_start_be
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_be .. :try_end_c1} :catch_c2

    .line 365
    goto :goto_c3

    .line 364
    :catch_c2
    move-exception p0

    .line 367
    :cond_c3
    :goto_c3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 368
    return v5
.end method

.method public static flush(Landroid/content/Context;)V
    .registers 3

    .line 135
    if-nez p0, :cond_3

    .line 136
    return-void

    .line 139
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 140
    if-nez v0, :cond_a

    .line 141
    goto :goto_b

    .line 140
    :cond_a
    move-object p0, v0

    .line 143
    :goto_b
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSetupComplete(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 144
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->backupNow(Landroid/content/Context;)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    .line 148
    :cond_14
    goto :goto_2e

    .line 146
    :catchall_15
    move-exception p0

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "flush failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_KEEPER"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    :goto_2e
    return-void
.end method

.method private static hasActiveDbSidecar(Ljava/io/File;Ljava/lang/String;)Z
    .registers 9

    .line 565
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-journal"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 566
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-lez v1, :cond_30

    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->hasHotJournalHeader(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 567
    return v2

    .line 569
    :cond_30
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "-wal"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 570
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_57

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide p0

    cmp-long v0, p0, v3

    if-lez v0, :cond_57

    goto :goto_58

    :cond_57
    const/4 v2, 0x0

    :goto_58
    return v2
.end method

.method private static hasHotJournalHeader(Ljava/io/File;)Z
    .registers 7

    .line 574
    nop

    .line 576
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_8} :catch_4e
    .catchall {:try_start_3 .. :try_end_8} :catchall_45

    .line 577
    const/16 p0, 0x1c

    :try_start_a
    new-array v1, p0, [B

    .line 578
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 579
    :goto_e
    if-ge v4, p0, :cond_1b

    .line 580
    rsub-int/lit8 v5, v4, 0x1c

    invoke-virtual {v2, v1, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_16} :catch_42
    .catchall {:try_start_a .. :try_end_16} :catchall_3f

    .line 581
    if-gez v5, :cond_19

    .line 582
    goto :goto_1b

    .line 584
    :cond_19
    add-int/2addr v4, v5

    .line 585
    goto :goto_e

    .line 586
    :cond_1b
    :goto_1b
    if-ge v4, p0, :cond_25

    .line 587
    nop

    .line 599
    nop

    .line 601
    :try_start_1f
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    .line 603
    goto :goto_24

    .line 602
    :catch_23
    move-exception p0

    .line 587
    :goto_24
    return v3

    .line 589
    :cond_25
    const/4 v4, 0x0

    :goto_26
    if-ge v4, p0, :cond_37

    .line 590
    :try_start_28
    aget-byte v5, v1, v4
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2a} :catch_42
    .catchall {:try_start_28 .. :try_end_2a} :catchall_3f

    if-eqz v5, :cond_34

    .line 591
    nop

    .line 599
    nop

    .line 601
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    .line 603
    goto :goto_33

    .line 602
    :catch_32
    move-exception p0

    .line 591
    :goto_33
    return v0

    .line 589
    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 595
    :cond_37
    nop

    .line 599
    nop

    .line 601
    :try_start_39
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3d

    .line 603
    goto :goto_3e

    .line 602
    :catch_3d
    move-exception p0

    .line 595
    :goto_3e
    return v3

    .line 599
    :catchall_3f
    move-exception p0

    move-object v1, v2

    goto :goto_46

    .line 596
    :catch_42
    move-exception p0

    move-object v1, v2

    goto :goto_4f

    .line 599
    :catchall_45
    move-exception p0

    :goto_46
    if-eqz v1, :cond_4d

    .line 601
    :try_start_48
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_4c

    .line 603
    goto :goto_4d

    .line 602
    :catch_4c
    move-exception v0

    .line 605
    :cond_4d
    :goto_4d
    throw p0

    .line 596
    :catch_4e
    move-exception p0

    .line 597
    :goto_4f
    nop

    .line 599
    if-eqz v1, :cond_57

    .line 601
    :try_start_52
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_55} :catch_56

    .line 603
    goto :goto_57

    .line 602
    :catch_56
    move-exception p0

    .line 597
    :cond_57
    :goto_57
    return v0
.end method

.method private static isNumericName(Ljava/lang/String;)Z
    .registers 6

    .line 850
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 851
    return v1

    .line 853
    :cond_8
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2d

    const/4 v3, 0x1

    if-ne v0, v2, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 854
    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_1b

    .line 855
    return v1

    .line 857
    :cond_1b
    nop

    :goto_1c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_33

    .line 858
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 859
    const/16 v4, 0x30

    if-lt v2, v4, :cond_32

    const/16 v4, 0x39

    if-le v2, v4, :cond_2f

    goto :goto_32

    .line 857
    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 860
    :cond_32
    :goto_32
    return v1

    .line 863
    :cond_33
    return v3
.end method

.method private static isSetupComplete(Landroid/content/Context;)Z
    .registers 4

    .line 215
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "ePub"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 216
    const-string v1, "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    xor-int/2addr p0, v2

    return p0

    .line 217
    :catchall_10
    move-exception p0

    .line 218
    return v0
.end method

.method private static isSqliteFile(Ljava/io/File;)Z
    .registers 7

    .line 609
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gez v5, :cond_c

    .line 610
    return v4

    .line 612
    :cond_c
    nop

    .line 614
    const/4 v0, 0x0

    :try_start_e
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_13} :catch_5f
    .catchall {:try_start_e .. :try_end_13} :catchall_56

    .line 615
    const/16 p0, 0x10

    :try_start_15
    new-array v0, p0, [B

    .line 616
    const/4 v2, 0x0

    .line 617
    :goto_18
    if-ge v2, p0, :cond_25

    .line 618
    rsub-int/lit8 v3, v2, 0x10

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_20} :catch_53
    .catchall {:try_start_15 .. :try_end_20} :catchall_50

    .line 619
    if-gez v3, :cond_23

    .line 620
    goto :goto_25

    .line 622
    :cond_23
    add-int/2addr v2, v3

    .line 623
    goto :goto_18

    .line 624
    :cond_25
    :goto_25
    if-ge v2, p0, :cond_2f

    .line 625
    nop

    .line 632
    nop

    .line 634
    :try_start_29
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_2d

    .line 636
    goto :goto_2e

    .line 635
    :catch_2d
    move-exception p0

    .line 625
    :goto_2e
    return v4

    .line 627
    :cond_2f
    :try_start_2f
    new-instance p0, Ljava/lang/String;

    const-string v2, "US-ASCII"

    invoke-direct {p0, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 628
    const-string v2, "SQLite format 3"

    const/16 v3, 0xf

    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_49

    aget-byte p0, v0, v3
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_46} :catch_53
    .catchall {:try_start_2f .. :try_end_46} :catchall_50

    if-nez p0, :cond_49

    const/4 v4, 0x1

    .line 632
    :cond_49
    nop

    .line 634
    :try_start_4a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_4e

    .line 636
    goto :goto_4f

    .line 635
    :catch_4e
    move-exception p0

    .line 628
    :goto_4f
    return v4

    .line 632
    :catchall_50
    move-exception p0

    move-object v0, v1

    goto :goto_57

    .line 629
    :catch_53
    move-exception p0

    move-object v0, v1

    goto :goto_60

    .line 632
    :catchall_56
    move-exception p0

    :goto_57
    if-eqz v0, :cond_5e

    .line 634
    :try_start_59
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5c} :catch_5d

    .line 636
    goto :goto_5e

    .line 635
    :catch_5d
    move-exception v0

    .line 638
    :cond_5e
    :goto_5e
    throw p0

    .line 629
    :catch_5f
    move-exception p0

    .line 630
    :goto_60
    nop

    .line 632
    if-eqz v0, :cond_68

    .line 634
    :try_start_63
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_67

    .line 636
    goto :goto_68

    .line 635
    :catch_67
    move-exception p0

    .line 630
    :cond_68
    :goto_68
    return v4
.end method

.method private static mirrorTree(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Z)I
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)I"
        }
    .end annotation

    .line 420
    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    .line 421
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_14

    .line 422
    return v1

    .line 424
    :cond_14
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    .line 425
    if-nez v11, :cond_1b

    .line 426
    return v1

    .line 428
    :cond_1b
    array-length v12, v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1e
    if-ge v13, v12, :cond_14c

    aget-object v0, v11, v13

    .line 429
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 430
    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 431
    move-object/from16 v15, p2

    goto/16 :goto_148

    .line 434
    :cond_32
    const-string v2, "anilist_session.json"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 435
    move-object/from16 v15, p2

    goto/16 :goto_148

    .line 437
    :cond_3e
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "/"

    if-nez v2, :cond_4a

    move-object/from16 v15, p2

    move-object v2, v1

    goto :goto_61

    :cond_4a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v15, p2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 438
    :goto_61
    new-instance v4, Ljava/io/File;

    move-object/from16 v7, p1

    invoke-direct {v4, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 439
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_82

    .line 440
    const/16 v16, 0x0

    move-object v1, v4

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, v16

    invoke-static/range {v0 .. v7}, Lde/telekom/epub/keeper/AppDataKeeper;->mirrorTree(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Z)I

    move-result v0

    add-int/2addr v14, v0

    goto/16 :goto_148

    .line 441
    :cond_82
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_148

    .line 442
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v16, 0x0

    cmp-long v7, v5, v16

    if-gtz v7, :cond_94

    .line 443
    goto/16 :goto_148

    .line 445
    :cond_94
    if-eqz p7, :cond_d5

    const-string v5, "databases"

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d5

    .line 448
    const-string v5, "-journal"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_d1

    const-string v5, "-wal"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_d1

    const-string v5, "-shm"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_bc

    .line 449
    goto/16 :goto_148

    .line 451
    :cond_bc
    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_c4

    .line 452
    goto/16 :goto_148

    .line 454
    :cond_c4
    move-object/from16 v5, p0

    invoke-static {v5, v1}, Lde/telekom/epub/keeper/AppDataKeeper;->hasActiveDbSidecar(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d7

    .line 457
    invoke-interface {v8, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 458
    goto/16 :goto_148

    .line 448
    :cond_d1
    move-object/from16 v5, p0

    goto/16 :goto_148

    .line 445
    :cond_d5
    move-object/from16 v5, p0

    .line 461
    :cond_d7
    invoke-interface {v8, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 462
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, p3

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 464
    invoke-interface {v10, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_130

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_130

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-nez v7, :cond_130

    .line 466
    goto :goto_148

    .line 468
    :cond_130
    invoke-static {v0, v4}, Lde/telekom/epub/keeper/AppDataKeeper;->copyRaw(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_139

    .line 469
    add-int/lit8 v14, v14, 0x1

    goto :goto_148

    .line 472
    :cond_139
    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 473
    if-eqz v0, :cond_145

    .line 474
    invoke-interface {v10, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_148

    .line 476
    :cond_145
    invoke-interface {v10, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    :cond_148
    :goto_148
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_1e

    .line 481
    :cond_14c
    return v14
.end method

.method private static pruneTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 543
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 544
    if-nez p0, :cond_7

    .line 545
    return-void

    .line 547
    :cond_7
    array-length v0, p0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_60

    aget-object v2, p0, v1

    .line 548
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 549
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_19

    move-object v4, v3

    goto :goto_30

    :cond_19
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 550
    :goto_30
    const-string v5, ".tmp"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 551
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5d

    .line 552
    :cond_3c
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_52

    .line 553
    invoke-static {v2, v4, p2}, Lde/telekom/epub/keeper/AppDataKeeper;->pruneTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 554
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 555
    if-eqz v3, :cond_5c

    array-length v3, v3

    if-nez v3, :cond_5c

    .line 556
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5c

    .line 558
    :cond_52
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5c

    .line 559
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5d

    .line 558
    :cond_5c
    :goto_5c
    nop

    .line 547
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 562
    :cond_60
    return-void
.end method

.method private static readState(Ljava/io/File;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 485
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 486
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 487
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_13

    .line 488
    return-object v0

    .line 490
    :cond_13
    nop

    .line 492
    const/4 p0, 0x0

    :try_start_15
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v1, "UTF-8"

    invoke-direct {v3, v4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_26} :catch_60
    .catchall {:try_start_15 .. :try_end_26} :catchall_55

    .line 494
    :goto_26
    :try_start_26
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4b

    .line 495
    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 496
    if-lez v1, :cond_4a

    add-int/lit8 v3, v1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 497
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_4a} :catch_52
    .catchall {:try_start_26 .. :try_end_4a} :catchall_50

    .line 499
    :cond_4a
    goto :goto_26

    .line 502
    :cond_4b
    nop

    .line 504
    :try_start_4c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_4f} :catch_67

    goto :goto_66

    .line 502
    :catchall_50
    move-exception p0

    goto :goto_58

    .line 500
    :catch_52
    move-exception p0

    move-object p0, v2

    goto :goto_61

    .line 502
    :catchall_55
    move-exception v0

    move-object v2, p0

    move-object p0, v0

    :goto_58
    if-eqz v2, :cond_5f

    .line 504
    :try_start_5a
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5d} :catch_5e

    .line 506
    goto :goto_5f

    .line 505
    :catch_5e
    move-exception v0

    .line 508
    :cond_5f
    :goto_5f
    throw p0

    .line 500
    :catch_60
    move-exception v1

    .line 502
    :goto_61
    if-eqz p0, :cond_69

    .line 504
    :try_start_63
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_67

    .line 506
    :goto_66
    goto :goto_69

    .line 505
    :catch_67
    move-exception p0

    goto :goto_66

    .line 509
    :cond_69
    :goto_69
    return-object v0
.end method

.method private static requestBackup()V
    .registers 2

    .line 152
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 153
    const/4 v1, 0x1

    :try_start_4
    sput-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    .line 154
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 155
    monitor-exit v0

    .line 156
    return-void

    .line 155
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private static restoreIfNeeded(Landroid/content/Context;)V
    .registers 11

    .line 231
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 232
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->backupDir()Ljava/io/File;

    move-result-object p0

    .line 233
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.info"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_f8

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_24

    goto/16 :goto_f8

    .line 237
    :cond_24
    new-instance v1, Ljava/io/File;

    const-string v2, "shared_prefs/ePub.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    .line 238
    new-instance v3, Ljava/io/File;

    const-string v4, "databases/pageplace.db"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    .line 239
    if-eqz v1, :cond_3f

    if-eqz v3, :cond_3f

    .line 240
    return-void

    .line 242
    :cond_3f
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const-string v2, "TOLINO_KEEPER"

    if-nez v1, :cond_52

    .line 243
    const-string p0, "backup exists but has no setup state; restore skipped"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    return-void

    .line 246
    :cond_52
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_63

    .line 247
    const-string p0, "backup database is missing or invalid; restore skipped"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    return-void

    .line 250
    :cond_63
    nop

    .line 251
    nop

    .line 252
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 253
    if-nez p0, :cond_6c

    .line 254
    return-void

    .line 256
    :cond_6c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 257
    array-length v3, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_74
    if-ge v5, v3, :cond_84

    aget-object v6, p0, v5

    .line 258
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_81

    .line 259
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    :cond_81
    add-int/lit8 v5, v5, 0x1

    goto :goto_74

    .line 262
    :cond_84
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v5, 0x0

    const/4 v1, 0x0

    :goto_8b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ce

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 263
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "files"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b8

    .line 264
    new-instance v7, Ljava/io/File;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v8, "epub.properties"

    invoke-direct {v7, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 265
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_b8

    .line 266
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 269
    :cond_b8
    new-instance v7, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v7}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreTree(Ljava/io/File;Ljava/io/File;)[J

    move-result-object v3

    .line 270
    aget-wide v7, v3, v4

    long-to-int v8, v7

    add-int/2addr v1, v8

    .line 271
    const/4 v7, 0x1

    aget-wide v7, v3, v7

    add-long/2addr v5, v7

    .line 272
    goto :goto_8b

    .line 273
    :cond_ce
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "restored "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " files ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-wide/16 v0, 0x400

    div-long/2addr v5, v0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " KB) from SD backup"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    return-void

    .line 235
    :cond_f8
    :goto_f8
    return-void
.end method

.method private static restoreTree(Ljava/io/File;Ljava/io/File;)[J
    .registers 19

    .line 277
    nop

    .line 278
    nop

    .line 279
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_15

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_15

    .line 280
    new-array v0, v1, [J

    fill-array-data v0, :array_a2

    return-object v0

    .line 282
    :cond_15
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 283
    if-nez v0, :cond_21

    .line 284
    new-array v0, v1, [J

    fill-array-data v0, :array_ae

    return-object v0

    .line 286
    :cond_21
    array-length v2, v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v8, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_28
    const/4 v10, 0x1

    if-ge v6, v2, :cond_9a

    aget-object v11, v0, v6

    .line 287
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    .line 288
    const-string v13, ".tmp"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_3c

    .line 289
    move-object/from16 v14, p1

    goto :goto_97

    .line 291
    :cond_3c
    const-string v13, "files"

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_53

    const-string v13, "epub.properties"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_53

    .line 293
    move-object/from16 v14, p1

    goto :goto_97

    .line 295
    :cond_53
    new-instance v13, Ljava/io/File;

    move-object/from16 v14, p1

    invoke-direct {v13, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 296
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v15

    if-eqz v15, :cond_6c

    .line 297
    invoke-static {v11, v13}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreTree(Ljava/io/File;Ljava/io/File;)[J

    move-result-object v11

    .line 298
    aget-wide v12, v11, v3

    long-to-int v13, v12

    add-int/2addr v7, v13

    .line 299
    aget-wide v10, v11, v10

    add-long/2addr v8, v10

    .line 300
    :cond_6b
    goto :goto_97

    :cond_6c
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_6b

    .line 301
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v15

    cmp-long v10, v15, v4

    if-gtz v10, :cond_7b

    .line 302
    goto :goto_97

    .line 304
    :cond_7b
    const-string v10, ".db"

    invoke-virtual {v12, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8a

    invoke-static {v11}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v10

    if-nez v10, :cond_8a

    .line 305
    goto :goto_97

    .line 307
    :cond_8a
    invoke-static {v11, v13}, Lde/telekom/epub/keeper/AppDataKeeper;->copyRaw(Ljava/io/File;Ljava/io/File;)Z

    move-result v10

    if-eqz v10, :cond_97

    .line 308
    add-int/lit8 v7, v7, 0x1

    .line 309
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v8, v10

    .line 286
    :cond_97
    :goto_97
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 313
    :cond_9a
    new-array v0, v1, [J

    int-to-long v1, v7

    aput-wide v1, v0, v3

    aput-wide v8, v0, v10

    return-object v0

    :array_a2
    .array-data 8
        0x0
        0x0
    .end array-data

    :array_ae
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method public static start(Landroid/content/Context;)V
    .registers 6

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 66
    if-nez v0, :cond_7

    .line 67
    goto :goto_8

    .line 66
    :cond_7
    move-object p0, v0

    .line 69
    :goto_8
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 70
    :try_start_b
    sget-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sStarted:Z

    if-eqz v1, :cond_11

    .line 71
    monitor-exit v0

    return-void

    .line 73
    :cond_11
    const/4 v1, 0x1

    sput-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sStarted:Z

    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    .line 75
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_80

    .line 77
    :try_start_1b
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreIfNeeded(Landroid/content/Context;)V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 80
    goto :goto_38

    .line 78
    :catchall_1f
    move-exception v0

    .line 79
    const-string v2, "TOLINO_KEEPER"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "restore failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    :goto_38
    :try_start_38
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_48

    .line 83
    move-object v0, p0

    check-cast v0, Landroid/app/Application;

    new-instance v2, Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;-><init>(Lde/telekom/epub/keeper/AppDataKeeper$1;)V

    invoke-virtual {v0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 85
    :cond_48
    nop

    .line 86
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/keeper/AppDataKeeper$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/keeper/AppDataKeeper$1;-><init>(Landroid/content/Context;)V

    const-string p0, "AppDataKeeper"

    invoke-direct {v0, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 93
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->requestBackup()V

    .line 94
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 95
    const-string p0, "TOLINO_KEEPER"

    const-string v0, "keeper started"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_65
    .catchall {:try_start_38 .. :try_end_65} :catchall_66

    .line 98
    goto :goto_7f

    .line 96
    :catchall_66
    move-exception p0

    .line 97
    const-string v0, "TOLINO_KEEPER"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "worker start failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :goto_7f
    return-void

    .line 75
    :catchall_80
    move-exception p0

    :try_start_81
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_80

    throw p0
.end method

.method private static workerLoop(Landroid/content/Context;)V
    .registers 11

    .line 160
    nop

    :goto_1
    nop

    .line 161
    nop

    .line 162
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :goto_6
    :try_start_6
    sget-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_12

    .line 165
    sput-boolean v3, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    .line 166
    nop

    .line 167
    const/4 v1, 0x1

    const/4 v4, 0x0

    goto :goto_37

    .line 169
    :cond_12
    nop

    .line 170
    sget-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sCleanupDone:Z

    const-wide/16 v4, 0x0

    if-nez v1, :cond_86

    sget-wide v6, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    cmp-long v1, v6, v4

    if-lez v1, :cond_86

    .line 171
    sget-wide v6, Lde/telekom/epub/keeper/AppDataKeeper;->sNextCleanupAt:J

    cmp-long v1, v6, v4

    if-lez v1, :cond_26

    goto :goto_2b

    :cond_26
    sget-wide v6, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    const-wide/16 v8, 0x4e20

    add-long/2addr v6, v8

    .line 172
    :goto_2b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v6, v8

    .line 173
    cmp-long v1, v6, v4

    if-gtz v1, :cond_85

    .line 174
    nop

    .line 175
    const/4 v1, 0x0

    const/4 v4, 0x1

    .line 189
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_6 .. :try_end_38} :catchall_9c

    .line 191
    if-eqz v1, :cond_46

    :try_start_3a
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSetupComplete(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 192
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->backupNow(Landroid/content/Context;)V

    goto :goto_46

    .line 207
    :catchall_44
    move-exception v0

    goto :goto_69

    .line 194
    :cond_46
    :goto_46
    if-eqz v4, :cond_82

    .line 195
    nop

    .line 196
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSetupComplete(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 197
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanupCaches(Landroid/content/Context;)Z

    move-result v3

    .line 199
    :cond_53
    if-eqz v3, :cond_58

    .line 200
    sput-boolean v2, Lde/telekom/epub/keeper/AppDataKeeper;->sCleanupDone:Z

    goto :goto_82

    .line 202
    :cond_58
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_5b
    .catchall {:try_start_3a .. :try_end_5b} :catchall_44

    .line 203
    :try_start_5b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3a98

    add-long/2addr v1, v3

    sput-wide v1, Lde/telekom/epub/keeper/AppDataKeeper;->sNextCleanupAt:J

    .line 204
    monitor-exit v0

    goto :goto_82

    :catchall_66
    move-exception v1

    monitor-exit v0
    :try_end_68
    .catchall {:try_start_5b .. :try_end_68} :catchall_66

    :try_start_68
    throw v1
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_44

    .line 208
    :goto_69
    const-string v1, "TOLINO_KEEPER"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "worker error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_83

    .line 209
    :cond_82
    :goto_82
    nop

    .line 210
    :goto_83
    goto/16 :goto_1

    .line 177
    :cond_85
    goto :goto_87

    .line 180
    :cond_86
    move-wide v6, v4

    :goto_87
    cmp-long v1, v6, v4

    if-lez v1, :cond_91

    .line 181
    :try_start_8b
    sget-object v1, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    invoke-virtual {v1, v6, v7}, Ljava/lang/Object;->wait(J)V

    goto :goto_96

    .line 183
    :cond_91
    sget-object v1, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_96
    .catch Ljava/lang/InterruptedException; {:try_start_8b .. :try_end_96} :catch_99
    .catchall {:try_start_8b .. :try_end_96} :catchall_9c

    .line 187
    :goto_96
    nop

    .line 188
    goto/16 :goto_6

    .line 185
    :catch_99
    move-exception p0

    .line 186
    :try_start_9a
    monitor-exit v0

    return-void

    .line 189
    :catchall_9c
    move-exception p0

    monitor-exit v0
    :try_end_9e
    .catchall {:try_start_9a .. :try_end_9e} :catchall_9c

    goto :goto_a0

    :goto_9f
    throw p0

    :goto_a0
    goto :goto_9f
.end method

.method private static writeInfo(Ljava/io/File;Landroid/content/Context;)V
    .registers 9

    .line 642
    nop

    .line 643
    nop

    .line 645
    const/4 v0, 0x0

    :try_start_3
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 646
    iget v0, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 647
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_14

    .line 649
    goto :goto_17

    .line 648
    :catchall_14
    move-exception p1

    const-string p1, ""

    .line 650
    :goto_17
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.info.tmp"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 651
    new-instance v2, Ljava/io/File;

    const-string v3, "keeper.info"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 652
    nop

    .line 654
    const/4 p0, 0x0

    :try_start_27
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2c} :catch_7d

    .line 655
    :try_start_2c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "time="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\nversionCode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\nversionName="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 658
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 659
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 660
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_6c} :catch_7a

    .line 661
    nop

    .line 662
    :try_start_6d
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 663
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 665
    :cond_76
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_79} :catch_7d

    .line 674
    goto :goto_88

    .line 666
    :catch_7a
    move-exception p0

    move-object p0, v3

    goto :goto_7e

    :catch_7d
    move-exception p1

    .line 667
    :goto_7e
    if-eqz p0, :cond_85

    .line 669
    :try_start_80
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_83} :catch_84

    .line 671
    goto :goto_85

    .line 670
    :catch_84
    move-exception p0

    .line 673
    :cond_85
    :goto_85
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 675
    :goto_88
    return-void
.end method

.method private static writeState(Ljava/io/File;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 513
    new-instance v0, Ljava/io/File;

    const-string v1, "keeper.state.tmp"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 514
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 515
    nop

    .line 517
    const/4 p0, 0x0

    :try_start_10
    new-instance v2, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/OutputStreamWriter;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_21} :catch_69

    .line 518
    :try_start_21
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_29
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_52

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 519
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 520
    const/16 v4, 0x9

    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(I)V

    .line 521
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 522
    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(I)V

    .line 523
    goto :goto_29

    .line 524
    :cond_52
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 525
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_58} :catch_66

    .line 526
    nop

    .line 527
    :try_start_59
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_62

    .line 528
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 530
    :cond_62
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_65} :catch_69

    .line 539
    goto :goto_74

    .line 531
    :catch_66
    move-exception p0

    move-object p0, v2

    goto :goto_6a

    :catch_69
    move-exception p1

    .line 532
    :goto_6a
    if-eqz p0, :cond_71

    .line 534
    :try_start_6c
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_70

    .line 536
    goto :goto_71

    .line 535
    :catch_70
    move-exception p0

    .line 538
    :cond_71
    :goto_71
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 540
    :goto_74
    return-void
.end method
