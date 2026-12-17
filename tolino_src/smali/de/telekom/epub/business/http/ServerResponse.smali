.class public Lde/telekom/epub/business/http/ServerResponse;
.super Ljava/lang/Object;
.source "ServerResponse.java"


# instance fields
.field private final responseTimestamp:Ljava/lang/String;

.field private final result:Ljava/lang/String;

.field private final statusCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p2, p0, Lde/telekom/epub/business/http/ServerResponse;->result:Ljava/lang/String;

    .line 28
    iput p1, p0, Lde/telekom/epub/business/http/ServerResponse;->statusCode:I

    .line 29
    iput-object p3, p0, Lde/telekom/epub/business/http/ServerResponse;->responseTimestamp:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getResponseTimestamp()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lde/telekom/epub/business/http/ServerResponse;->responseTimestamp:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lde/telekom/epub/business/http/ServerResponse;->result:Ljava/lang/String;

    return-object v0
.end method

.method public getStatusCode()I
    .locals 1

    .line 56
    iget v0, p0, Lde/telekom/epub/business/http/ServerResponse;->statusCode:I

    return v0
.end method
