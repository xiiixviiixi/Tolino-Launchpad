.class final Lcom/ibm/icu/text/CollatorReader$3;
.super Ljava/lang/Object;
.source "CollatorReader.java"

# interfaces
.implements Lcom/ibm/icu/impl/ICUBinary$Authenticate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/CollatorReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 583
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isDataVersionAcceptable([B)Z
    .locals 4

    const/4 v0, 0x0

    .line 585
    aget-byte v1, p1, v0

    invoke-static {}, Lcom/ibm/icu/text/CollatorReader;->access$100()[B

    move-result-object v2

    aget-byte v2, v2, v0

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    aget-byte p1, p1, v3

    invoke-static {}, Lcom/ibm/icu/text/CollatorReader;->access$100()[B

    move-result-object v1

    aget-byte v1, v1, v3

    if-lt p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method
