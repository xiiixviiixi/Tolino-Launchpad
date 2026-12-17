.class public Lorg/readium/sdk/android/launcher/ContainerHolder;
.super Ljava/lang/Object;
.source "ContainerHolder.java"


# static fields
.field private static final INSTANCE:Lorg/readium/sdk/android/launcher/ContainerHolder;


# instance fields
.field private final containers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lorg/readium/sdk/android/Container;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lorg/readium/sdk/android/launcher/ContainerHolder;

    invoke-direct {v0}, Lorg/readium/sdk/android/launcher/ContainerHolder;-><init>()V

    sput-object v0, Lorg/readium/sdk/android/launcher/ContainerHolder;->INSTANCE:Lorg/readium/sdk/android/launcher/ContainerHolder;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerHolder;->containers:Ljava/util/Map;

    return-void
.end method

.method public static getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;
    .locals 1

    .line 38
    sget-object v0, Lorg/readium/sdk/android/launcher/ContainerHolder;->INSTANCE:Lorg/readium/sdk/android/launcher/ContainerHolder;

    return-object v0
.end method


# virtual methods
.method public get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerHolder;->containers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/Container;

    return-object p1
.end method

.method public put(Ljava/lang/Long;Lorg/readium/sdk/android/Container;)Lorg/readium/sdk/android/Container;
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerHolder;->containers:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/Container;

    return-object p1
.end method

.method public remove(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;
    .locals 1

    .line 46
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/ContainerHolder;->containers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/Container;

    return-object p1
.end method
