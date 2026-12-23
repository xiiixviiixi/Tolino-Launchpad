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

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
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

    .line 727
    if-eqz p0, :cond_26

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_26

    .line 730
    :cond_9
    nop

    .line 731
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 732
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 735
    :cond_17
    :try_start_17
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_20} :catch_21

    .line 737
    goto :goto_22

    .line 736
    :catch_21
    move-exception v0

    .line 738
    :goto_22
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 739
    return-void

    .line 728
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

    .line 705
    if-eqz p0, :cond_c5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_c5

    .line 708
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

    .line 717
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 718
    const-string v0, "?size="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c4

    .line 719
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

    .line 720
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

    .line 721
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

    .line 709
    :cond_89
    :goto_89
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 710
    if-ltz v0, :cond_a0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_a0

    .line 711
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 713
    :cond_a0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 714
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b8

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 715
    :cond_b8
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 716
    nop

    .line 724
    :cond_c4
    :goto_c4
    return-void

    .line 706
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

    .line 694
    if-eqz p0, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2e

    .line 697
    :cond_9
    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 698
    const-string v0, "[^\\w-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 699
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 700
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 701
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 702
    return-void

    .line 695
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static backupDir()Ljava/io/File;
    .registers 4

    .line 195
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

    .line 339
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 340
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->backupDir()Ljava/io/File;

    move-result-object v1

    .line 341
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1c

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 342
    return-void

    .line 344
    :cond_1c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 345
    const-string v3, "shared_prefs"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    const-string v3, "databases"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 347
    const-string v3, "files"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 348
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 349
    const/4 v4, 0x0

    if-eqz v3, :cond_59

    .line 350
    array-length v5, v3

    const/4 v6, 0x0

    :goto_39
    if-ge v6, v5, :cond_59

    aget-object v7, v3, v6

    .line 351
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_56

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "app_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_56

    .line 352
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    :cond_56
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 356
    :cond_59
    invoke-static {v1}, Lde/telekom/epub/keeper/AppDataKeeper;->readState(Ljava/io/File;)Ljava/util/Map;

    move-result-object v3

    .line 357
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 358
    nop

    .line 359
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

    .line 360
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_9a

    .line 362
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 363
    new-instance v15, Ljava/util/HashSet;

    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    .line 364
    const-string v9, ""

    const/4 v14, 0x1

    move-object v8, v6

    move-object v11, v15

    move-object v12, v3

    move-object v13, v5

    invoke-static/range {v7 .. v14}, Lde/telekom/epub/keeper/AppDataKeeper;->mirrorTree(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Map;Ljava/util/Map;Z)I

    move-result v7

    add-int/2addr v4, v7

    .line 365
    const-string v7, ""

    invoke-static {v6, v7, v15}, Lde/telekom/epub/keeper/AppDataKeeper;->pruneTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 367
    :cond_9a
    goto :goto_67

    .line 368
    :cond_9b
    invoke-interface {v5, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a4

    .line 369
    invoke-static {v1, v5}, Lde/telekom/epub/keeper/AppDataKeeper;->writeState(Ljava/io/File;Ljava/util/Map;)V

    .line 371
    :cond_a4
    if-gtz v4, :cond_b3

    new-instance v0, Ljava/io/File;

    const-string v2, "keeper.info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b8

    .line 372
    :cond_b3
    move-object/from16 v0, p0

    invoke-static {v1, v0}, Lde/telekom/epub/keeper/AppDataKeeper;->writeInfo(Ljava/io/File;Landroid/content/Context;)V

    .line 374
    :cond_b8
    if-lez v4, :cond_d8

    .line 375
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

    .line 377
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

    .line 776
    nop

    .line 777
    nop

    .line 778
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 779
    const/4 v2, 0x3

    if-nez v1, :cond_f

    .line 780
    new-array v0, v2, [J

    fill-array-data v0, :array_64

    return-object v0

    .line 782
    :cond_f
    array-length v3, v1

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-wide v7, v5

    const/4 v9, 0x0

    :goto_15
    if-ge v9, v3, :cond_56

    aget-object v10, v1, v9

    .line 783
    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_22

    .line 784
    move-object/from16 v11, p1

    goto :goto_53

    .line 786
    :cond_22
    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v11, p2, v11

    const-wide/32 v13, 0x2bf20

    cmp-long v0, v11, v13

    if-gtz v0, :cond_32

    .line 787
    move-object/from16 v11, p1

    goto :goto_53

    .line 791
    :cond_32
    :try_start_32
    invoke-virtual {v10}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_36} :catch_37

    .line 794
    goto :goto_3c

    .line 792
    :catch_37
    move-exception v0

    .line 793
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 795
    :goto_3c
    move-object/from16 v11, p1

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 796
    goto :goto_53

    .line 798
    :cond_45
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v12

    .line 799
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_53

    .line 800
    const-wide/16 v14, 0x1

    add-long/2addr v5, v14

    .line 801
    add-long/2addr v7, v12

    .line 782
    :cond_53
    :goto_53
    add-int/lit8 v9, v9, 0x1

    goto :goto_15

    .line 804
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

    .line 746
    nop

    .line 747
    nop

    .line 748
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 749
    const/4 v1, 0x3

    if-nez v0, :cond_f

    .line 750
    new-array v0, v1, [J

    fill-array-data v0, :array_64

    return-object v0

    .line 752
    :cond_f
    array-length v2, v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v6, v4

    const/4 v8, 0x0

    :goto_15
    if-ge v8, v2, :cond_57

    aget-object v9, v0, v8

    .line 753
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-nez v10, :cond_22

    .line 754
    move-object/from16 v11, p1

    goto :goto_54

    .line 756
    :cond_22
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    .line 757
    move-object/from16 v11, p1

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2f

    .line 758
    goto :goto_54

    .line 760
    :cond_2f
    if-eqz p4, :cond_38

    invoke-static {v10}, Lde/telekom/epub/keeper/AppDataKeeper;->isNumericName(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_38

    .line 761
    goto :goto_54

    .line 763
    :cond_38
    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    sub-long v12, p2, v12

    const-wide/32 v14, 0x2bf20

    cmp-long v10, v12, v14

    if-gtz v10, :cond_46

    .line 764
    goto :goto_54

    .line 766
    :cond_46
    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    .line 767
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    move-result v9

    if-eqz v9, :cond_54

    .line 768
    const-wide/16 v9, 0x1

    add-long/2addr v4, v9

    .line 769
    add-long/2addr v6, v12

    .line 752
    :cond_54
    :goto_54
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    .line 772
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

    .line 640
    const-string v0, "TOLINO_KEEPER"

    const-string v1, "pageplace.db"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 641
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

    .line 644
    :cond_1d
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 645
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 646
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 647
    nop

    .line 648
    nop

    .line 650
    const/4 v5, 0x0

    :try_start_2f
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v6, 0x1

    invoke-static {p0, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_38
    .catchall {:try_start_2f .. :try_end_38} :catchall_114

    .line 651
    :try_start_38
    const-string v7, "SELECT deliverableId, frontCoverUrl, scaledCoverUrl, contentPath FROM deliverables"

    invoke-virtual {p0, v7, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_110

    .line 652
    :goto_3e
    :try_start_3e
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    const/4 v9, 0x2

    if-eqz v8, :cond_83

    .line 653
    invoke-interface {v7, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_4d

    move-object v8, v5

    goto :goto_51

    :cond_4d
    invoke-interface {v7, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 654
    :goto_51
    invoke-interface {v7, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v10

    if-eqz v10, :cond_59

    move-object v10, v5

    goto :goto_5d

    :cond_59
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 655
    :goto_5d
    invoke-interface {v7, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v11

    if-eqz v11, :cond_65

    move-object v9, v5

    goto :goto_69

    :cond_65
    invoke-interface {v7, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 656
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

    .line 657
    :goto_76
    invoke-static {v8, v2, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addId(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    .line 658
    invoke-static {v10, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addCoverUrl(Ljava/lang/String;Ljava/util/Set;)V

    .line 659
    invoke-static {v9, v3}, Lde/telekom/epub/keeper/AppDataKeeper;->addCoverUrl(Ljava/lang/String;Ljava/util/Set;)V

    .line 660
    invoke-static {v11, v4}, Lde/telekom/epub/keeper/AppDataKeeper;->addContentPath(Ljava/lang/String;Ljava/util/Set;)V
    :try_end_82
    .catchall {:try_start_3e .. :try_end_82} :catchall_10e

    .line 661
    goto :goto_3e

    .line 666
    :cond_83
    if-eqz v7, :cond_8a

    .line 668
    :try_start_85
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    .line 670
    goto :goto_8a

    .line 669
    :catchall_89
    move-exception v5

    .line 672
    :cond_8a
    :goto_8a
    if-eqz p0, :cond_92

    .line 674
    :try_start_8c
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_90

    .line 676
    :goto_8f
    goto :goto_92

    .line 675
    :catchall_90
    move-exception p0

    goto :goto_8f

    .line 680
    :cond_92
    :goto_92
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    const-string v7, ".tolino"

    invoke-direct {p0, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 681
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 683
    new-instance v5, Ljava/io/File;

    const-string v10, "cover_images_original"

    invoke-direct {v5, p0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5, v2, v7, v8, v1}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanNamedDir(Ljava/io/File;Ljava/util/Set;JZ)[J

    move-result-object v1

    .line 684
    new-instance v2, Ljava/io/File;

    const-string v5, "cover_images"

    invoke-direct {v2, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v7, v8, v6}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanNamedDir(Ljava/io/File;Ljava/util/Set;JZ)[J

    move-result-object v2

    .line 685
    new-instance v3, Ljava/io/File;

    const-string v5, "epub"

    invoke-direct {v3, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4, v7, v8}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanContentDir(Ljava/io/File;Ljava/util/Set;J)[J

    move-result-object p0

    .line 687
    aget-wide v3, v1, v9

    aget-wide v7, v2, v9

    add-long/2addr v3, v7

    aget-wide v7, p0, v9

    add-long/2addr v3, v7

    .line 688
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

    .line 690
    return v6

    .line 662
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

    .line 663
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

    .line 664
    nop

    .line 666
    if-eqz v7, :cond_134

    .line 668
    :try_start_12f
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_132
    .catchall {:try_start_12f .. :try_end_132} :catchall_133

    .line 670
    goto :goto_134

    .line 669
    :catchall_133
    move-exception p0

    .line 672
    :cond_134
    :goto_134
    if-eqz v5, :cond_13b

    .line 674
    :try_start_136
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_139
    .catchall {:try_start_136 .. :try_end_139} :catchall_13a

    .line 676
    goto :goto_13b

    .line 675
    :catchall_13a
    move-exception p0

    .line 664
    :cond_13b
    :goto_13b
    return v1

    .line 666
    :catchall_13c
    move-exception p0

    if-eqz v7, :cond_144

    .line 668
    :try_start_13f
    invoke-interface {v7}, Landroid/database/Cursor;->close()V
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_143

    .line 670
    goto :goto_144

    .line 669
    :catchall_143
    move-exception v0

    .line 672
    :cond_144
    :goto_144
    if-eqz v5, :cond_14b

    .line 674
    :try_start_146
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_14a

    .line 676
    goto :goto_14b

    .line 675
    :catchall_14a
    move-exception v0

    .line 678
    :cond_14b
    :goto_14b
    throw p0

    .line 642
    :cond_14c
    :goto_14c
    return v1
.end method

.method private static copyRaw(Ljava/io/File;Ljava/io/File;)Z
    .registers 13

    .line 279
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 280
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f

    .line 281
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 283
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

    .line 284
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 285
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    .line 286
    nop

    .line 287
    nop

    .line 289
    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_37
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3c} :catch_8d

    .line 290
    :try_start_3c
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_41} :catch_8b

    .line 291
    const v9, 0x8000

    :try_start_44
    new-array v9, v9, [B

    .line 293
    :goto_46
    invoke-virtual {v7, v9}, Ljava/io/FileInputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_50

    .line 294
    invoke-virtual {v8, v9, v5, v10}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_46

    .line 296
    :cond_50
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    .line 297
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_56} :catch_88

    .line 298
    nop

    .line 299
    :try_start_57
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_5a} :catch_8b

    .line 300
    nop

    .line 302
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

    .line 306
    :cond_6c
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_75

    .line 307
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 309
    :cond_75
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_7f

    .line 310
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 311
    return v5

    .line 313
    :cond_7f
    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setLastModified(J)Z

    .line 314
    const/4 p0, 0x1

    return p0

    .line 303
    :cond_84
    :goto_84
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_87
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_87} :catch_8d

    .line 304
    return v5

    .line 315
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

    .line 316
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

    .line 317
    if-eqz v6, :cond_bc

    .line 319
    :try_start_b7
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_ba} :catch_bb

    .line 321
    goto :goto_bc

    .line 320
    :catch_bb
    move-exception p0

    .line 323
    :cond_bc
    :goto_bc
    if-eqz v7, :cond_c3

    .line 325
    :try_start_be
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_be .. :try_end_c1} :catch_c2

    .line 327
    goto :goto_c3

    .line 326
    :catch_c2
    move-exception p0

    .line 329
    :cond_c3
    :goto_c3
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 330
    return v5
.end method

.method public static flush(Landroid/content/Context;)V
    .registers 3

    .line 133
    if-nez p0, :cond_3

    .line 134
    return-void

    .line 137
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 138
    if-nez v0, :cond_a

    .line 139
    goto :goto_b

    .line 138
    :cond_a
    move-object p0, v0

    .line 141
    :goto_b
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSetupComplete(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 142
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->backupNow(Landroid/content/Context;)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    .line 146
    :cond_14
    goto :goto_2e

    .line 144
    :catchall_15
    move-exception p0

    .line 145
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

    .line 147
    :goto_2e
    return-void
.end method

.method private static hasActiveDbSidecar(Ljava/io/File;Ljava/lang/String;)Z
    .registers 9

    .line 523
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

    .line 524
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

    .line 525
    return v2

    .line 527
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

    .line 528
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

    .line 532
    nop

    .line 534
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_8} :catch_4e
    .catchall {:try_start_3 .. :try_end_8} :catchall_45

    .line 535
    const/16 p0, 0x1c

    :try_start_a
    new-array v1, p0, [B

    .line 536
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 537
    :goto_e
    if-ge v4, p0, :cond_1b

    .line 538
    rsub-int/lit8 v5, v4, 0x1c

    invoke-virtual {v2, v1, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_16} :catch_42
    .catchall {:try_start_a .. :try_end_16} :catchall_3f

    .line 539
    if-gez v5, :cond_19

    .line 540
    goto :goto_1b

    .line 542
    :cond_19
    add-int/2addr v4, v5

    .line 543
    goto :goto_e

    .line 544
    :cond_1b
    :goto_1b
    if-ge v4, p0, :cond_25

    .line 545
    nop

    .line 557
    nop

    .line 559
    :try_start_1f
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    .line 561
    goto :goto_24

    .line 560
    :catch_23
    move-exception p0

    .line 545
    :goto_24
    return v3

    .line 547
    :cond_25
    const/4 v4, 0x0

    :goto_26
    if-ge v4, p0, :cond_37

    .line 548
    :try_start_28
    aget-byte v5, v1, v4
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2a} :catch_42
    .catchall {:try_start_28 .. :try_end_2a} :catchall_3f

    if-eqz v5, :cond_34

    .line 549
    nop

    .line 557
    nop

    .line 559
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    .line 561
    goto :goto_33

    .line 560
    :catch_32
    move-exception p0

    .line 549
    :goto_33
    return v0

    .line 547
    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 553
    :cond_37
    nop

    .line 557
    nop

    .line 559
    :try_start_39
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3d

    .line 561
    goto :goto_3e

    .line 560
    :catch_3d
    move-exception p0

    .line 553
    :goto_3e
    return v3

    .line 557
    :catchall_3f
    move-exception p0

    move-object v1, v2

    goto :goto_46

    .line 554
    :catch_42
    move-exception p0

    move-object v1, v2

    goto :goto_4f

    .line 557
    :catchall_45
    move-exception p0

    :goto_46
    if-eqz v1, :cond_4d

    .line 559
    :try_start_48
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_4c

    .line 561
    goto :goto_4d

    .line 560
    :catch_4c
    move-exception v0

    .line 563
    :cond_4d
    :goto_4d
    throw p0

    .line 554
    :catch_4e
    move-exception p0

    .line 555
    :goto_4f
    nop

    .line 557
    if-eqz v1, :cond_57

    .line 559
    :try_start_52
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_55} :catch_56

    .line 561
    goto :goto_57

    .line 560
    :catch_56
    move-exception p0

    .line 555
    :cond_57
    :goto_57
    return v0
.end method

.method private static isNumericName(Ljava/lang/String;)Z
    .registers 6

    .line 808
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 809
    return v1

    .line 811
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

    .line 812
    :goto_14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_1b

    .line 813
    return v1

    .line 815
    :cond_1b
    nop

    :goto_1c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_33

    .line 816
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 817
    const/16 v4, 0x30

    if-lt v2, v4, :cond_32

    const/16 v4, 0x39

    if-le v2, v4, :cond_2f

    goto :goto_32

    .line 815
    :cond_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    .line 818
    :cond_32
    :goto_32
    return v1

    .line 821
    :cond_33
    return v3
.end method

.method private static isSetupComplete(Landroid/content/Context;)Z
    .registers 4

    .line 187
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "ePub"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 188
    const-string v1, "de.telekom.epub.PREFS_FIRST_TIME_USAGE"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    xor-int/2addr p0, v2

    return p0

    .line 189
    :catchall_10
    move-exception p0

    .line 190
    return v0
.end method

.method private static isSqliteFile(Ljava/io/File;)Z
    .registers 7

    .line 567
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x10

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-gez v5, :cond_c

    .line 568
    return v4

    .line 570
    :cond_c
    nop

    .line 572
    const/4 v0, 0x0

    :try_start_e
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_13} :catch_5f
    .catchall {:try_start_e .. :try_end_13} :catchall_56

    .line 573
    const/16 p0, 0x10

    :try_start_15
    new-array v0, p0, [B

    .line 574
    const/4 v2, 0x0

    .line 575
    :goto_18
    if-ge v2, p0, :cond_25

    .line 576
    rsub-int/lit8 v3, v2, 0x10

    invoke-virtual {v1, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_20} :catch_53
    .catchall {:try_start_15 .. :try_end_20} :catchall_50

    .line 577
    if-gez v3, :cond_23

    .line 578
    goto :goto_25

    .line 580
    :cond_23
    add-int/2addr v2, v3

    .line 581
    goto :goto_18

    .line 582
    :cond_25
    :goto_25
    if-ge v2, p0, :cond_2f

    .line 583
    nop

    .line 590
    nop

    .line 592
    :try_start_29
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_2c} :catch_2d

    .line 594
    goto :goto_2e

    .line 593
    :catch_2d
    move-exception p0

    .line 583
    :goto_2e
    return v4

    .line 585
    :cond_2f
    :try_start_2f
    new-instance p0, Ljava/lang/String;

    const-string v2, "US-ASCII"

    invoke-direct {p0, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 586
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

    .line 590
    :cond_49
    nop

    .line 592
    :try_start_4a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_4e

    .line 594
    goto :goto_4f

    .line 593
    :catch_4e
    move-exception p0

    .line 586
    :goto_4f
    return v4

    .line 590
    :catchall_50
    move-exception p0

    move-object v0, v1

    goto :goto_57

    .line 587
    :catch_53
    move-exception p0

    move-object v0, v1

    goto :goto_60

    .line 590
    :catchall_56
    move-exception p0

    :goto_57
    if-eqz v0, :cond_5e

    .line 592
    :try_start_59
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5c} :catch_5d

    .line 594
    goto :goto_5e

    .line 593
    :catch_5d
    move-exception v0

    .line 596
    :cond_5e
    :goto_5e
    throw p0

    .line 587
    :catch_5f
    move-exception p0

    .line 588
    :goto_60
    nop

    .line 590
    if-eqz v0, :cond_68

    .line 592
    :try_start_63
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_67

    .line 594
    goto :goto_68

    .line 593
    :catch_67
    move-exception p0

    .line 588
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

    .line 382
    move-object/from16 v8, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    .line 383
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_14

    .line 384
    return v1

    .line 386
    :cond_14
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v11

    .line 387
    if-nez v11, :cond_1b

    .line 388
    return v1

    .line 390
    :cond_1b
    array-length v12, v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1e
    if-ge v13, v12, :cond_140

    aget-object v0, v11, v13

    .line 391
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 392
    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 393
    move-object/from16 v15, p2

    goto/16 :goto_13c

    .line 395
    :cond_32
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "/"

    if-nez v2, :cond_3e

    move-object/from16 v15, p2

    move-object v2, v1

    goto :goto_55

    :cond_3e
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

    .line 396
    :goto_55
    new-instance v4, Ljava/io/File;

    move-object/from16 v7, p1

    invoke-direct {v4, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 397
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_76

    .line 398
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

    goto/16 :goto_13c

    .line 399
    :cond_76
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_13c

    .line 400
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v16, 0x0

    cmp-long v7, v5, v16

    if-gtz v7, :cond_88

    .line 401
    goto/16 :goto_13c

    .line 403
    :cond_88
    if-eqz p7, :cond_c9

    const-string v5, "databases"

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c9

    .line 406
    const-string v5, "-journal"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_c5

    const-string v5, "-wal"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_c5

    const-string v5, "-shm"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b0

    .line 407
    goto/16 :goto_13c

    .line 409
    :cond_b0
    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_b8

    .line 410
    goto/16 :goto_13c

    .line 412
    :cond_b8
    move-object/from16 v5, p0

    invoke-static {v5, v1}, Lde/telekom/epub/keeper/AppDataKeeper;->hasActiveDbSidecar(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cb

    .line 415
    invoke-interface {v8, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 416
    goto/16 :goto_13c

    .line 406
    :cond_c5
    move-object/from16 v5, p0

    goto/16 :goto_13c

    .line 403
    :cond_c9
    move-object/from16 v5, p0

    .line 419
    :cond_cb
    invoke-interface {v8, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 420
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

    .line 421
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

    .line 422
    invoke-interface {v10, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_124

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_124

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v7, v2, v5

    if-nez v7, :cond_124

    .line 424
    goto :goto_13c

    .line 426
    :cond_124
    invoke-static {v0, v4}, Lde/telekom/epub/keeper/AppDataKeeper;->copyRaw(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_12d

    .line 427
    add-int/lit8 v14, v14, 0x1

    goto :goto_13c

    .line 430
    :cond_12d
    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 431
    if-eqz v0, :cond_139

    .line 432
    invoke-interface {v10, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_13c

    .line 434
    :cond_139
    invoke-interface {v10, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    :cond_13c
    :goto_13c
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_1e

    .line 439
    :cond_140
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

    .line 501
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 502
    if-nez p0, :cond_7

    .line 503
    return-void

    .line 505
    :cond_7
    array-length v0, p0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_60

    aget-object v2, p0, v1

    .line 506
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 507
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

    .line 508
    :goto_30
    const-string v5, ".tmp"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 509
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5d

    .line 510
    :cond_3c
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_52

    .line 511
    invoke-static {v2, v4, p2}, Lde/telekom/epub/keeper/AppDataKeeper;->pruneTree(Ljava/io/File;Ljava/lang/String;Ljava/util/Set;)V

    .line 512
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 513
    if-eqz v3, :cond_5c

    array-length v3, v3

    if-nez v3, :cond_5c

    .line 514
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5c

    .line 516
    :cond_52
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5c

    .line 517
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_5d

    .line 516
    :cond_5c
    :goto_5c
    nop

    .line 505
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 520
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

    .line 443
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 444
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 445
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_13

    .line 446
    return-object v0

    .line 448
    :cond_13
    nop

    .line 450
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

    .line 452
    :goto_26
    :try_start_26
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4b

    .line 453
    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 454
    if-lez v1, :cond_4a

    add-int/lit8 v3, v1, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 455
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

    .line 457
    :cond_4a
    goto :goto_26

    .line 460
    :cond_4b
    nop

    .line 462
    :try_start_4c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4f
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_4f} :catch_67

    goto :goto_66

    .line 460
    :catchall_50
    move-exception p0

    goto :goto_58

    .line 458
    :catch_52
    move-exception p0

    move-object p0, v2

    goto :goto_61

    .line 460
    :catchall_55
    move-exception v0

    move-object v2, p0

    move-object p0, v0

    :goto_58
    if-eqz v2, :cond_5f

    .line 462
    :try_start_5a
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5d
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5d} :catch_5e

    .line 464
    goto :goto_5f

    .line 463
    :catch_5e
    move-exception v0

    .line 466
    :cond_5f
    :goto_5f
    throw p0

    .line 458
    :catch_60
    move-exception v1

    .line 460
    :goto_61
    if-eqz p0, :cond_69

    .line 462
    :try_start_63
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_66} :catch_67

    .line 464
    :goto_66
    goto :goto_69

    .line 463
    :catch_67
    move-exception p0

    goto :goto_66

    .line 467
    :cond_69
    :goto_69
    return-object v0
.end method

.method private static requestBackup()V
    .registers 2

    .line 150
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 151
    const/4 v1, 0x1

    :try_start_4
    sput-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    .line 152
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 153
    monitor-exit v0

    .line 154
    return-void

    .line 153
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private static restoreIfNeeded(Landroid/content/Context;)V
    .registers 10

    .line 203
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 204
    invoke-static {}, Lde/telekom/epub/keeper/AppDataKeeper;->backupDir()Ljava/io/File;

    move-result-object p0

    .line 205
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.info"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_d7

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_24

    goto/16 :goto_d7

    .line 209
    :cond_24
    new-instance v1, Ljava/io/File;

    const-string v2, "shared_prefs/ePub.xml"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    .line 210
    new-instance v3, Ljava/io/File;

    const-string v4, "databases/pageplace.db"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    .line 211
    if-eqz v1, :cond_3f

    if-eqz v3, :cond_3f

    .line 212
    return-void

    .line 214
    :cond_3f
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const-string v2, "TOLINO_KEEPER"

    if-nez v1, :cond_52

    .line 215
    const-string p0, "backup exists but has no setup state; restore skipped"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    return-void

    .line 218
    :cond_52
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_63

    .line 219
    const-string p0, "backup database is missing or invalid; restore skipped"

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    return-void

    .line 222
    :cond_63
    nop

    .line 223
    nop

    .line 224
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 225
    if-nez p0, :cond_6c

    .line 226
    return-void

    .line 228
    :cond_6c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 229
    array-length v3, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_74
    if-ge v5, v3, :cond_84

    aget-object v6, p0, v5

    .line 230
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_81

    .line 231
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_81
    add-int/lit8 v5, v5, 0x1

    goto :goto_74

    .line 234
    :cond_84
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v5, 0x0

    const/4 v1, 0x0

    :goto_8b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ad

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 235
    new-instance v7, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v7}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreTree(Ljava/io/File;Ljava/io/File;)[J

    move-result-object v3

    .line 236
    aget-wide v7, v3, v4

    long-to-int v8, v7

    add-int/2addr v1, v8

    .line 237
    const/4 v7, 0x1

    aget-wide v7, v3, v7

    add-long/2addr v5, v7

    .line 238
    goto :goto_8b

    .line 239
    :cond_ad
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

    .line 240
    return-void

    .line 207
    :cond_d7
    :goto_d7
    return-void
.end method

.method private static restoreTree(Ljava/io/File;Ljava/io/File;)[J
    .registers 19

    .line 243
    nop

    .line 244
    nop

    .line 245
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_15

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_15

    .line 246
    new-array v0, v1, [J

    fill-array-data v0, :array_8c

    return-object v0

    .line 248
    :cond_15
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 249
    if-nez v0, :cond_21

    .line 250
    new-array v0, v1, [J

    fill-array-data v0, :array_98

    return-object v0

    .line 252
    :cond_21
    array-length v2, v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v8, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_28
    const/4 v10, 0x1

    if-ge v6, v2, :cond_83

    aget-object v11, v0, v6

    .line 253
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    .line 254
    const-string v13, ".tmp"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_3c

    .line 255
    move-object/from16 v14, p1

    goto :goto_80

    .line 257
    :cond_3c
    new-instance v13, Ljava/io/File;

    move-object/from16 v14, p1

    invoke-direct {v13, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 258
    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v15

    if-eqz v15, :cond_55

    .line 259
    invoke-static {v11, v13}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreTree(Ljava/io/File;Ljava/io/File;)[J

    move-result-object v11

    .line 260
    aget-wide v12, v11, v3

    long-to-int v13, v12

    add-int/2addr v7, v13

    .line 261
    aget-wide v10, v11, v10

    add-long/2addr v8, v10

    .line 262
    :cond_54
    goto :goto_80

    :cond_55
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_54

    .line 263
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v15

    cmp-long v10, v15, v4

    if-gtz v10, :cond_64

    .line 264
    goto :goto_80

    .line 266
    :cond_64
    const-string v10, ".db"

    invoke-virtual {v12, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_73

    invoke-static {v11}, Lde/telekom/epub/keeper/AppDataKeeper;->isSqliteFile(Ljava/io/File;)Z

    move-result v10

    if-nez v10, :cond_73

    .line 267
    goto :goto_80

    .line 269
    :cond_73
    invoke-static {v11, v13}, Lde/telekom/epub/keeper/AppDataKeeper;->copyRaw(Ljava/io/File;Ljava/io/File;)Z

    move-result v10

    if-eqz v10, :cond_80

    .line 270
    add-int/lit8 v7, v7, 0x1

    .line 271
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v8, v10

    .line 252
    :cond_80
    :goto_80
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 275
    :cond_83
    new-array v0, v1, [J

    int-to-long v1, v7

    aput-wide v1, v0, v3

    aput-wide v8, v0, v10

    return-object v0

    nop

    :array_8c
    .array-data 8
        0x0
        0x0
    .end array-data

    :array_98
    .array-data 8
        0x0
        0x0
    .end array-data
.end method

.method public static start(Landroid/content/Context;)V
    .registers 6

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 65
    if-nez v0, :cond_7

    .line 66
    goto :goto_8

    .line 65
    :cond_7
    move-object p0, v0

    .line 68
    :goto_8
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 69
    :try_start_b
    sget-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sStarted:Z

    if-eqz v1, :cond_11

    .line 70
    monitor-exit v0

    return-void

    .line 72
    :cond_11
    const/4 v1, 0x1

    sput-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sStarted:Z

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    .line 74
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_7d

    .line 76
    :try_start_1b
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->restoreIfNeeded(Landroid/content/Context;)V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 79
    goto :goto_38

    .line 77
    :catchall_1f
    move-exception v0

    .line 78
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

    .line 81
    :goto_38
    :try_start_38
    instance-of v0, p0, Landroid/app/Application;

    if-eqz v0, :cond_48

    .line 82
    move-object v0, p0

    check-cast v0, Landroid/app/Application;

    new-instance v2, Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lde/telekom/epub/keeper/AppDataKeeper$Lifecycle;-><init>(Lde/telekom/epub/keeper/AppDataKeeper$1;)V

    invoke-virtual {v0, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 84
    :cond_48
    nop

    .line 85
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/keeper/AppDataKeeper$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/keeper/AppDataKeeper$1;-><init>(Landroid/content/Context;)V

    const-string p0, "AppDataKeeper"

    invoke-direct {v0, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 92
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 93
    const-string p0, "TOLINO_KEEPER"

    const-string v0, "keeper started"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_62
    .catchall {:try_start_38 .. :try_end_62} :catchall_63

    .line 96
    goto :goto_7c

    .line 94
    :catchall_63
    move-exception p0

    .line 95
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

    .line 97
    :goto_7c
    return-void

    .line 74
    :catchall_7d
    move-exception p0

    :try_start_7e
    monitor-exit v0
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7d

    throw p0
.end method

.method private static workerLoop(Landroid/content/Context;)V
    .registers 8

    .line 158
    nop

    :goto_1
    sget-object v0, Lde/telekom/epub/keeper/AppDataKeeper;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 159
    :try_start_4
    sget-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_5c

    if-nez v1, :cond_11

    .line 161
    const-wide/16 v1, 0x3a98

    :try_start_a
    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_d} :catch_e
    .catchall {:try_start_a .. :try_end_d} :catchall_5c

    .line 164
    goto :goto_11

    .line 162
    :catch_e
    move-exception p0

    .line 163
    :try_start_f
    monitor-exit v0

    return-void

    .line 166
    :cond_11
    :goto_11
    const/4 v1, 0x0

    sput-boolean v1, Lde/telekom/epub/keeper/AppDataKeeper;->sBackupRequested:Z

    .line 167
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_5c

    .line 169
    :try_start_15
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->isSetupComplete(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1c

    .line 170
    goto :goto_1

    .line 172
    :cond_1c
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->backupNow(Landroid/content/Context;)V

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 174
    sget-boolean v2, Lde/telekom/epub/keeper/AppDataKeeper;->sCleanupDone:Z

    if-nez v2, :cond_5b

    sget-wide v2, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_5b

    sget-wide v2, Lde/telekom/epub/keeper/AppDataKeeper;->sStartAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v4, v0, v2

    if-ltz v4, :cond_5b

    .line 175
    invoke-static {p0}, Lde/telekom/epub/keeper/AppDataKeeper;->cleanupCaches(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 176
    const/4 v0, 0x1

    sput-boolean v0, Lde/telekom/epub/keeper/AppDataKeeper;->sCleanupDone:Z
    :try_end_41
    .catchall {:try_start_15 .. :try_end_41} :catchall_42

    goto :goto_5b

    .line 179
    :catchall_42
    move-exception v0

    .line 180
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

    .line 181
    :cond_5b
    :goto_5b
    goto :goto_1

    .line 167
    :catchall_5c
    move-exception p0

    :try_start_5d
    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    goto :goto_60

    :goto_5f
    throw p0

    :goto_60
    goto :goto_5f
.end method

.method private static writeInfo(Ljava/io/File;Landroid/content/Context;)V
    .registers 9

    .line 600
    nop

    .line 601
    nop

    .line 603
    const/4 v0, 0x0

    :try_start_3
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 604
    iget v0, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 605
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_14

    .line 607
    goto :goto_17

    .line 606
    :catchall_14
    move-exception p1

    const-string p1, ""

    .line 608
    :goto_17
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.info.tmp"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 609
    new-instance v2, Ljava/io/File;

    const-string v3, "keeper.info"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 610
    nop

    .line 612
    const/4 p0, 0x0

    :try_start_27
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2c} :catch_7d

    .line 613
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

    .line 616
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 617
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 618
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_6c} :catch_7a

    .line 619
    nop

    .line 620
    :try_start_6d
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_76

    .line 621
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 623
    :cond_76
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_79} :catch_7d

    .line 632
    goto :goto_88

    .line 624
    :catch_7a
    move-exception p0

    move-object p0, v3

    goto :goto_7e

    :catch_7d
    move-exception p1

    .line 625
    :goto_7e
    if-eqz p0, :cond_85

    .line 627
    :try_start_80
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_83} :catch_84

    .line 629
    goto :goto_85

    .line 628
    :catch_84
    move-exception p0

    .line 631
    :cond_85
    :goto_85
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 633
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

    .line 471
    new-instance v0, Ljava/io/File;

    const-string v1, "keeper.state.tmp"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 472
    new-instance v1, Ljava/io/File;

    const-string v2, "keeper.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 473
    nop

    .line 475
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

    .line 476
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

    .line 477
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 478
    const/16 v4, 0x9

    invoke-virtual {v2, v4}, Ljava/io/BufferedWriter;->write(I)V

    .line 479
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 480
    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/io/BufferedWriter;->write(I)V

    .line 481
    goto :goto_29

    .line 482
    :cond_52
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 483
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_58} :catch_66

    .line 484
    nop

    .line 485
    :try_start_59
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_62

    .line 486
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 488
    :cond_62
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_65} :catch_69

    .line 497
    goto :goto_74

    .line 489
    :catch_66
    move-exception p0

    move-object p0, v2

    goto :goto_6a

    :catch_69
    move-exception p1

    .line 490
    :goto_6a
    if-eqz p0, :cond_71

    .line 492
    :try_start_6c
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_70

    .line 494
    goto :goto_71

    .line 493
    :catch_70
    move-exception p0

    .line 496
    :cond_71
    :goto_71
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 498
    :goto_74
    return-void
.end method
