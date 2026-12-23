.class public final Lde/telekom/epub/ui/activities/ReaderFastOpen;
.super Ljava/lang/Object;
.source "ReaderFastOpen.java"


# static fields
.field private static containers:Ljava/util/WeakHashMap;

.field private static scheduled:Ljava/util/WeakHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->scheduled:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->containers:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 5

    const/4 v3, 0x0

    if-eqz p0, :cond_fail

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_fail_try

    :try_start_1
    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_fail_try
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception v0

    return v3

    :cond_fail
    return v3
.end method

.method public static onResume(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    return-void
.end method

.method public static openLocalAsync(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;[B[B)V
    .locals 0

    return-void
.end method

.method public static declared-synchronized peekContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Container;
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->containers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/Container;

    return-object v0
.end method

.method public static postOpen(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    return-void
.end method

.method public static declared-synchronized storeContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lorg/readium/sdk/android/Container;)V
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->containers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static declared-synchronized takeContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Container;
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->containers:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/Container;

    return-object v0
.end method
