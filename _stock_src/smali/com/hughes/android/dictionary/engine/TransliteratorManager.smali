.class public Lcom/hughes/android/dictionary/engine/TransliteratorManager;
.super Ljava/lang/Object;
.source "TransliteratorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;
    }
.end annotation


# static fields
.field private static callbacks:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;",
            ">;"
        }
    .end annotation
.end field

.field private static final init:Ljava/lang/Runnable;

.field private static ready:Z = false

.field private static starting:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->callbacks:Ljava/util/List;

    .line 44
    new-instance v0, Lcom/hughes/android/dictionary/engine/TransliteratorManager$1;

    invoke-direct {v0}, Lcom/hughes/android/dictionary/engine/TransliteratorManager$1;-><init>()V

    sput-object v0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .locals 1

    .line 22
    sget-object v0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->callbacks:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 22
    sput-boolean p0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->ready:Z

    return p0
.end method

.method public static declared-synchronized init(Lcom/hughes/android/dictionary/engine/TransliteratorManager$Callback;)Z
    .locals 3

    const-class v0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;

    monitor-enter v0

    .line 31
    :try_start_0
    sget-boolean v1, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->ready:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 32
    monitor-exit v0

    return v2

    :cond_0
    if-eqz p0, :cond_1

    .line 35
    :try_start_1
    sget-object v1, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->callbacks:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    :cond_1
    sget-boolean p0, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->starting:Z

    if-nez p0, :cond_2

    .line 38
    sput-boolean v2, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->starting:Z

    .line 39
    new-instance p0, Ljava/lang/Thread;

    sget-object v1, Lcom/hughes/android/dictionary/engine/TransliteratorManager;->init:Ljava/lang/Runnable;

    invoke-direct {p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    const/4 p0, 0x0

    .line 41
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
