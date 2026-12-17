.class Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;
.super Ljava/lang/Object;
.source "OAuthSignatureMethod.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/oauth/signature/OAuthSignatureMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ComparableParameter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;",
        ">;"
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/String;

.field final value:Ljava/util/Map$Entry;


# direct methods
.method constructor <init>(Ljava/util/Map$Entry;)V
    .locals 2

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 315
    iput-object p1, p0, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->value:Ljava/util/Map$Entry;

    .line 316
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 317
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x20

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->key:Ljava/lang/String;

    return-void
.end method

.method private static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 328
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;

    invoke-virtual {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->compareTo(Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;)I
    .locals 1

    .line 332
    iget-object v0, p0, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->key:Ljava/lang/String;

    iget-object p1, p1, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 337
    iget-object v0, p0, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->key:Ljava/lang/String;

    return-object v0
.end method
