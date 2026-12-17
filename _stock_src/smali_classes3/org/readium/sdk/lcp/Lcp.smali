.class public Lorg/readium/sdk/lcp/Lcp;
.super Ljava/lang/Object;
.source "Lcp.java"


# static fields
.field private static netProvider:Lorg/readium/sdk/lcp/NetProvider;

.field private static storageProvider:Lorg/readium/sdk/lcp/StorageProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNetProvider()Lorg/readium/sdk/lcp/NetProvider;
    .locals 1

    .line 56
    sget-object v0, Lorg/readium/sdk/lcp/Lcp;->netProvider:Lorg/readium/sdk/lcp/NetProvider;

    return-object v0
.end method

.method public static getStorageProvider()Lorg/readium/sdk/lcp/StorageProvider;
    .locals 1

    .line 51
    sget-object v0, Lorg/readium/sdk/lcp/Lcp;->storageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    return-object v0
.end method

.method public static initialize(Lorg/readium/sdk/lcp/StorageProvider;Lorg/readium/sdk/lcp/NetProvider;)V
    .locals 0

    .line 44
    sput-object p0, Lorg/readium/sdk/lcp/Lcp;->storageProvider:Lorg/readium/sdk/lcp/StorageProvider;

    .line 47
    sput-object p1, Lorg/readium/sdk/lcp/Lcp;->netProvider:Lorg/readium/sdk/lcp/NetProvider;

    return-void
.end method
