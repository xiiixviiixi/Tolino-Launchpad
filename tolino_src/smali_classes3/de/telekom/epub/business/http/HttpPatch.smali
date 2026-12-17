.class public Lde/telekom/epub/business/http/HttpPatch;
.super Lorg/apache/http/client/methods/HttpPost;
.source "HttpPatch.java"


# static fields
.field public static final METHOD_PATCH:Ljava/lang/String; = "PATCH"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getMethod()Ljava/lang/String;
    .locals 1

    const-string v0, "PATCH"

    return-object v0
.end method
