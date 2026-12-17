.class public Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendUnauthorizedException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private httpReturnCode:I

.field private message:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->message:Ljava/lang/String;

    const/4 v0, -0x1

    .line 18
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>()V

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->message:Ljava/lang/String;

    const/4 v0, -0x1

    .line 18
    iput v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    .line 35
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->message:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/String;)V

    .line 49
    iput p2, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    const-string p1, ""

    .line 17
    iput-object p1, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->message:Ljava/lang/String;

    const/4 p1, -0x1

    .line 18
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>(Ljava/lang/Throwable;)V

    .line 74
    iput p2, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    return-void
.end method


# virtual methods
.method public getHttpReturnCode()I
    .locals 1

    .line 91
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->httpReturnCode:I

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->message:Ljava/lang/String;

    return-object v0
.end method
