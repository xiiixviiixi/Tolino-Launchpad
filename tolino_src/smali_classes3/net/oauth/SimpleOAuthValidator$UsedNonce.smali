.class Lnet/oauth/SimpleOAuthValidator$UsedNonce;
.super Ljava/lang/Object;
.source "SimpleOAuthValidator.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/oauth/SimpleOAuthValidator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UsedNonce"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lnet/oauth/SimpleOAuthValidator$UsedNonce;",
        ">;"
    }
.end annotation


# instance fields
.field private final sortKey:Ljava/lang/String;


# direct methods
.method varargs constructor <init>(J[Ljava/lang/String;)V
    .locals 3

    .line 274
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v1, p2

    const-string p1, "%20d"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 277
    array-length p1, p3

    :goto_0
    if-lt p2, p1, :cond_0

    .line 281
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    return-void

    .line 277
    :cond_0
    aget-object v1, p3, p2

    const-string v2, "&"

    .line 278
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_1

    const-string v1, " "

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lnet/oauth/SimpleOAuthValidator$UsedNonce;

    invoke-virtual {p0, p1}, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->compareTo(Lnet/oauth/SimpleOAuthValidator$UsedNonce;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lnet/oauth/SimpleOAuthValidator$UsedNonce;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    .line 302
    :cond_0
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    iget-object p1, p1, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    :goto_0
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 320
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_2

    return v0

    .line 322
    :cond_2
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    check-cast p1, Lnet/oauth/SimpleOAuthValidator$UsedNonce;

    iget-object p1, p1, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method getTimestamp()J
    .locals 3

    .line 287
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    const-string v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_0

    .line 289
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 290
    :cond_0
    iget-object v1, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 307
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 327
    iget-object v0, p0, Lnet/oauth/SimpleOAuthValidator$UsedNonce;->sortKey:Ljava/lang/String;

    return-object v0
.end method
