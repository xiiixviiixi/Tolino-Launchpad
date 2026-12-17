.class public Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendNoNetworkException.java"


# static fields
.field private static final serialVersionUID:J = 0x2a890c69cc2d7d5dL


# instance fields
.field private message:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;->message:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;->message:Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;->message:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;->message:Ljava/lang/String;

    return-object v0
.end method
