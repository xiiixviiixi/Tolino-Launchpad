.class public abstract Lnet/oauth/signature/OAuthSignatureMethod;
.super Ljava/lang/Object;
.source "OAuthSignatureMethod.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;
    }
.end annotation


# static fields
.field private static final BASE64:Lnet/oauth/signature/Base64;

.field private static final NAME_TO_CLASS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation
.end field

.field public static final _ACCESSOR:Ljava/lang/String; = "-Accessor"


# instance fields
.field private consumerSecret:Ljava/lang/String;

.field private tokenSecret:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 247
    new-instance v0, Lnet/oauth/signature/Base64;

    invoke-direct {v0}, Lnet/oauth/signature/Base64;-><init>()V

    sput-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->BASE64:Lnet/oauth/signature/Base64;

    .line 301
    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->NAME_TO_CLASS:Ljava/util/Map;

    .line 303
    const-class v0, Lnet/oauth/signature/HMAC_SHA1;

    const-string v1, "HMAC-SHA1"

    invoke-static {v1, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V

    .line 304
    const-class v0, Lnet/oauth/signature/PLAINTEXT;

    const-string v1, "PLAINTEXT"

    invoke-static {v1, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V

    .line 305
    const-class v0, Lnet/oauth/signature/RSA_SHA1;

    const-string v1, "RSA-SHA1"

    invoke-static {v1, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V

    .line 306
    const-class v0, Lnet/oauth/signature/HMAC_SHA1;

    const-string v1, "HMAC-SHA1-Accessor"

    invoke-static {v1, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V

    .line 307
    const-class v0, Lnet/oauth/signature/PLAINTEXT;

    const-string v1, "PLAINTEXT-Accessor"

    invoke-static {v1, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static base64Encode([B)Ljava/lang/String;
    .locals 2

    .line 244
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lnet/oauth/signature/OAuthSignatureMethod;->BASE64:Lnet/oauth/signature/Base64;

    invoke-virtual {v1, p0}, Lnet/oauth/signature/Base64;->encode([B)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([B)V

    return-object v0
.end method

.method public static decodeBase64(Ljava/lang/String;)[B
    .locals 1

    .line 240
    sget-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->BASE64:Lnet/oauth/signature/Base64;

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lnet/oauth/signature/Base64;->decode([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static equals(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    if-nez p1, :cond_2

    return v1

    .line 205
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_4

    .line 206
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-gtz p0, :cond_3

    return v0

    :cond_3
    return v1

    .line 207
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 208
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 209
    array-length v2, p0

    array-length v3, p1

    if-ne v2, v3, :cond_5

    const/4 v2, 0x0

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    :goto_0
    int-to-char v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 211
    :goto_1
    array-length v5, p0

    if-lt v3, v5, :cond_7

    if-nez v2, :cond_6

    return v0

    :cond_6
    return v1

    .line 212
    :cond_7
    aget-char v5, p0, v3

    aget-char v6, p1, v4

    xor-int/2addr v5, v6

    or-int/2addr v2, v5

    int-to-char v2, v2

    add-int/2addr v4, v0

    .line 213
    array-length v5, p1

    rem-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public static equals([B[B)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    return v0

    :cond_0
    return v1

    :cond_1
    if-nez p1, :cond_2

    return v1

    .line 228
    :cond_2
    array-length v2, p1

    if-gtz v2, :cond_4

    .line 229
    array-length p0, p0

    if-gtz p0, :cond_3

    return v0

    :cond_3
    return v1

    .line 230
    :cond_4
    array-length v2, p0

    array-length v3, p1

    if-ne v2, v3, :cond_5

    const/4 v2, 0x0

    goto :goto_0

    :cond_5
    const/4 v2, 0x1

    :goto_0
    int-to-byte v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 232
    :goto_1
    array-length v5, p0

    if-lt v3, v5, :cond_7

    if-nez v2, :cond_6

    return v0

    :cond_6
    return v1

    .line 233
    :cond_7
    aget-byte v5, p0, v3

    aget-byte v6, p1, v4

    xor-int/2addr v5, v6

    or-int/2addr v2, v5

    int-to-byte v2, v2

    add-int/2addr v4, v0

    .line 234
    array-length v5, p1

    rem-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public static getBaseString(Lnet/oauth/OAuthMessage;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lnet/oauth/OAuthMessage;->URL:Ljava/lang/String;

    const/16 v1, 0x3f

    .line 143
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    .line 145
    invoke-virtual {p0}, Lnet/oauth/OAuthMessage;->getParameters()Ljava/util/List;

    move-result-object v1

    goto :goto_0

    .line 148
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 149
    iget-object v3, p0, Lnet/oauth/OAuthMessage;->URL:Ljava/lang/String;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnet/oauth/OAuth;->decodeForm(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 150
    invoke-virtual {p0}, Lnet/oauth/OAuthMessage;->getParameters()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v3, 0x0

    .line 151
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v1, v2

    .line 153
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object p0, p0, Lnet/oauth/OAuthMessage;->method:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p0, 0x26

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    invoke-static {v0}, Lnet/oauth/signature/OAuthSignatureMethod;->normalizeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 155
    invoke-static {v1}, Lnet/oauth/signature/OAuthSignatureMethod;->normalizeParameters(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getParameters(Ljava/util/Collection;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 348
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 349
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;

    .line 350
    iget-object v1, v1, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;->value:Ljava/util/Map$Entry;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public static newMethod(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)Lnet/oauth/signature/OAuthSignatureMethod;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 262
    :try_start_0
    sget-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->NAME_TO_CLASS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-eqz v0, :cond_0

    .line 265
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/oauth/signature/OAuthSignatureMethod;

    .line 266
    invoke-virtual {v0, p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->initialize(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)V

    return-object v0

    .line 269
    :cond_0
    new-instance p0, Lnet/oauth/OAuthProblemException;

    const-string p1, "signature_method_rejected"

    invoke-direct {p0, p1}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    .line 270
    sget-object p1, Lnet/oauth/signature/OAuthSignatureMethod;->NAME_TO_CLASS:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    const-string v0, "oauth_acceptable_signature_methods"

    .line 273
    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    .line 272
    invoke-virtual {p0, v0, p1}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 275
    :cond_1
    throw p0
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    .line 279
    new-instance p1, Lnet/oauth/OAuthException;

    invoke-direct {p1, p0}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 277
    new-instance p1, Lnet/oauth/OAuthException;

    invoke-direct {p1, p0}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static newSigner(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)Lnet/oauth/signature/OAuthSignatureMethod;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;
        }
    .end annotation

    const-string v0, "oauth_signature_method"

    .line 251
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    .line 252
    invoke-virtual {p0}, Lnet/oauth/OAuthMessage;->getSignatureMethod()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->newMethod(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)Lnet/oauth/signature/OAuthSignatureMethod;

    move-result-object p0

    .line 254
    iget-object p1, p1, Lnet/oauth/OAuthAccessor;->tokenSecret:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->setTokenSecret(Ljava/lang/String;)V

    return-object p0
.end method

.method protected static normalizeParameters(Ljava/util/Collection;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 184
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .line 185
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    .line 184
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 186
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 191
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 192
    invoke-static {v0}, Lnet/oauth/signature/OAuthSignatureMethod;->getParameters(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lnet/oauth/OAuth;->formEncode(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 187
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "oauth_signature"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 188
    new-instance v2, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;

    invoke-direct {v2, v1}, Lnet/oauth/signature/OAuthSignatureMethod$ComparableParameter;-><init>(Ljava/util/Map$Entry;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method protected static normalizeUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 159
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 161
    invoke-virtual {v0}, Ljava/net/URI;->getAuthority()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http"

    .line 162
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result v2

    const/16 v4, 0x50

    if-eq v2, v4, :cond_1

    :cond_0
    const-string v2, "https"

    .line 163
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result v2

    const/16 v4, 0x1bb

    if-eq v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_3

    const-string v2, ":"

    .line 166
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_3

    .line 168
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 171
    :cond_3
    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 172
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_5

    :cond_4
    const-string v0, "/"

    .line 176
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, "://"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static registerMethodClass(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1

    if-nez p1, :cond_0

    .line 289
    invoke-static {p0}, Lnet/oauth/signature/OAuthSignatureMethod;->unregisterMethod(Ljava/lang/String;)V

    goto :goto_0

    .line 291
    :cond_0
    sget-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->NAME_TO_CLASS:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public static unregisterMethod(Ljava/lang/String;)V
    .locals 1

    .line 298
    sget-object v0, Lnet/oauth/signature/OAuthSignatureMethod;->NAME_TO_CLASS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected getConsumerSecret()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lnet/oauth/signature/OAuthSignatureMethod;->consumerSecret:Ljava/lang/String;

    return-object v0
.end method

.method protected abstract getSignature(Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation
.end method

.method protected getSignature(Lnet/oauth/OAuthMessage;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 80
    invoke-static {p1}, Lnet/oauth/signature/OAuthSignatureMethod;->getBaseString(Lnet/oauth/OAuthMessage;)Ljava/lang/String;

    move-result-object p1

    .line 81
    invoke-virtual {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->getSignature(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTokenSecret()Ljava/lang/String;
    .locals 1

    .line 132
    iget-object v0, p0, Lnet/oauth/signature/OAuthSignatureMethod;->tokenSecret:Ljava/lang/String;

    return-object v0
.end method

.method protected initialize(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 91
    iget-object v0, p2, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    iget-object v0, v0, Lnet/oauth/OAuthConsumer;->consumerSecret:Ljava/lang/String;

    const-string v1, "-Accessor"

    .line 92
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "oauth_accessor_secret"

    .line 96
    invoke-virtual {p2, p1}, Lnet/oauth/OAuthAccessor;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 98
    iget-object p2, p2, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    invoke-virtual {p2, p1}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    .line 101
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    const-string v0, ""

    .line 107
    :cond_2
    invoke-virtual {p0, v0}, Lnet/oauth/signature/OAuthSignatureMethod;->setConsumerSecret(Ljava/lang/String;)V

    return-void
.end method

.method protected abstract isValid(Ljava/lang/String;Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation
.end method

.method protected setConsumerSecret(Ljava/lang/String;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lnet/oauth/signature/OAuthSignatureMethod;->consumerSecret:Ljava/lang/String;

    return-void
.end method

.method public setTokenSecret(Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lnet/oauth/signature/OAuthSignatureMethod;->tokenSecret:Ljava/lang/String;

    return-void
.end method

.method public sign(Lnet/oauth/OAuthMessage;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 51
    new-instance v0, Lnet/oauth/OAuth$Parameter;

    .line 52
    invoke-virtual {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->getSignature(Lnet/oauth/OAuthMessage;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "oauth_signature"

    invoke-direct {v0, v2, v1}, Lnet/oauth/OAuth$Parameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    invoke-virtual {p1, v0}, Lnet/oauth/OAuthMessage;->addParameter(Ljava/util/Map$Entry;)V

    return-void
.end method

.method public validate(Lnet/oauth/OAuthMessage;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const-string v0, "oauth_signature"

    .line 64
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lnet/oauth/OAuthMessage;->getSignature()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-static {p1}, Lnet/oauth/signature/OAuthSignatureMethod;->getBaseString(Lnet/oauth/OAuthMessage;)Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-virtual {p0, v1, v2}, Lnet/oauth/signature/OAuthSignatureMethod;->isValid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 68
    :cond_0
    new-instance v3, Lnet/oauth/OAuthProblemException;

    const-string v4, "signature_invalid"

    invoke-direct {v3, v4}, Lnet/oauth/OAuthProblemException;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {v3, v0, v1}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "oauth_signature_base_string"

    .line 71
    invoke-virtual {v3, v0, v2}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 73
    invoke-virtual {p1}, Lnet/oauth/OAuthMessage;->getSignatureMethod()Ljava/lang/String;

    move-result-object p1

    const-string v0, "oauth_signature_method"

    .line 72
    invoke-virtual {v3, v0, p1}, Lnet/oauth/OAuthProblemException;->setParameter(Ljava/lang/String;Ljava/lang/Object;)V

    .line 74
    throw v3
.end method
