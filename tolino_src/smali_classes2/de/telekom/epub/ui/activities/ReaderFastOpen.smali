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
    .locals 5

    if-eqz p0, :cond_return

    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/activities/ReaderFastOpen;->scheduled:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_schedule

    return-void

    :cond_schedule
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/ReaderFastOpen$Init;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReaderFastOpen$Init;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-wide/16 v2, 0x40

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_return
    return-void

    :catchall_0
    move-exception v0

    return-void
.end method

.method public static openLocalAsync(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;[B[B)V
    .locals 2

    if-eqz p0, :cond_0

    :try_start_0
    new-instance v0, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/ReaderFastOpen$OpenTask;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;[B[B)V

    new-instance v1, Ljava/lang/Thread;

    const-string p1, "ReaderFastOpen"

    invoke-direct {v1, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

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
    .locals 3

    if-eqz p0, :cond_return

    :try_start_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$19;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$19;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :after_paging

    :catchall_0
    move-exception v0

    :after_paging
    const-string v1, "initPageSlider"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    const-string v1, "initContextMenuFunctionality"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    const-string v1, "initDogearController"

    invoke-static {p0, v1}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->invokeNoArg(Ljava/lang/Object;Ljava/lang/String;)Z

    :cond_return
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
