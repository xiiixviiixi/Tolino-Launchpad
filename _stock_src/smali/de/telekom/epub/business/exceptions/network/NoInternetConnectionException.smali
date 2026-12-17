.class public Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;
.super Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
.source "NoInternetConnectionException.java"


# static fields
.field private static final serialVersionUID:J = -0x4d9a8bc269c07cc2L


# instance fields
.field private final testOnlyBosh:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    .line 28
    iput-boolean p1, p0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;->testOnlyBosh:Z

    return-void
.end method


# virtual methods
.method public isTestOnlyBosh()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;->testOnlyBosh:Z

    return v0
.end method
