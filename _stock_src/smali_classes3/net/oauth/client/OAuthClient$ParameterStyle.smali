.class public final enum Lnet/oauth/client/OAuthClient$ParameterStyle;
.super Ljava/lang/Enum;
.source "OAuthClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/oauth/client/OAuthClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ParameterStyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/oauth/client/OAuthClient$ParameterStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTHORIZATION_HEADER:Lnet/oauth/client/OAuthClient$ParameterStyle;

.field public static final enum BODY:Lnet/oauth/client/OAuthClient$ParameterStyle;

.field private static final synthetic ENUM$VALUES:[Lnet/oauth/client/OAuthClient$ParameterStyle;

.field public static final enum QUERY_STRING:Lnet/oauth/client/OAuthClient$ParameterStyle;


# instance fields
.field private final replacement:Lnet/oauth/ParameterStyle;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 328
    new-instance v0, Lnet/oauth/client/OAuthClient$ParameterStyle;

    sget-object v1, Lnet/oauth/ParameterStyle;->AUTHORIZATION_HEADER:Lnet/oauth/ParameterStyle;

    const-string v2, "AUTHORIZATION_HEADER"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lnet/oauth/client/OAuthClient$ParameterStyle;-><init>(Ljava/lang/String;ILnet/oauth/ParameterStyle;)V

    sput-object v0, Lnet/oauth/client/OAuthClient$ParameterStyle;->AUTHORIZATION_HEADER:Lnet/oauth/client/OAuthClient$ParameterStyle;

    .line 329
    new-instance v0, Lnet/oauth/client/OAuthClient$ParameterStyle;

    sget-object v1, Lnet/oauth/ParameterStyle;->BODY:Lnet/oauth/ParameterStyle;

    const-string v2, "BODY"

    const/4 v4, 0x1

    invoke-direct {v0, v2, v4, v1}, Lnet/oauth/client/OAuthClient$ParameterStyle;-><init>(Ljava/lang/String;ILnet/oauth/ParameterStyle;)V

    sput-object v0, Lnet/oauth/client/OAuthClient$ParameterStyle;->BODY:Lnet/oauth/client/OAuthClient$ParameterStyle;

    .line 330
    new-instance v0, Lnet/oauth/client/OAuthClient$ParameterStyle;

    sget-object v1, Lnet/oauth/ParameterStyle;->QUERY_STRING:Lnet/oauth/ParameterStyle;

    const-string v2, "QUERY_STRING"

    const/4 v5, 0x2

    invoke-direct {v0, v2, v5, v1}, Lnet/oauth/client/OAuthClient$ParameterStyle;-><init>(Ljava/lang/String;ILnet/oauth/ParameterStyle;)V

    sput-object v0, Lnet/oauth/client/OAuthClient$ParameterStyle;->QUERY_STRING:Lnet/oauth/client/OAuthClient$ParameterStyle;

    const/4 v1, 0x3

    new-array v1, v1, [Lnet/oauth/client/OAuthClient$ParameterStyle;

    .line 327
    sget-object v2, Lnet/oauth/client/OAuthClient$ParameterStyle;->AUTHORIZATION_HEADER:Lnet/oauth/client/OAuthClient$ParameterStyle;

    aput-object v2, v1, v3

    sget-object v2, Lnet/oauth/client/OAuthClient$ParameterStyle;->BODY:Lnet/oauth/client/OAuthClient$ParameterStyle;

    aput-object v2, v1, v4

    aput-object v0, v1, v5

    sput-object v1, Lnet/oauth/client/OAuthClient$ParameterStyle;->ENUM$VALUES:[Lnet/oauth/client/OAuthClient$ParameterStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILnet/oauth/ParameterStyle;)V
    .locals 0

    .line 336
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 337
    iput-object p3, p0, Lnet/oauth/client/OAuthClient$ParameterStyle;->replacement:Lnet/oauth/ParameterStyle;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/oauth/client/OAuthClient$ParameterStyle;
    .locals 1

    .line 1
    const-class v0, Lnet/oauth/client/OAuthClient$ParameterStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/oauth/client/OAuthClient$ParameterStyle;

    return-object p0
.end method

.method public static values()[Lnet/oauth/client/OAuthClient$ParameterStyle;
    .locals 4

    .line 1
    sget-object v0, Lnet/oauth/client/OAuthClient$ParameterStyle;->ENUM$VALUES:[Lnet/oauth/client/OAuthClient$ParameterStyle;

    array-length v1, v0

    new-array v2, v1, [Lnet/oauth/client/OAuthClient$ParameterStyle;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getReplacement()Lnet/oauth/ParameterStyle;
    .locals 1

    .line 333
    iget-object v0, p0, Lnet/oauth/client/OAuthClient$ParameterStyle;->replacement:Lnet/oauth/ParameterStyle;

    return-object v0
.end method
