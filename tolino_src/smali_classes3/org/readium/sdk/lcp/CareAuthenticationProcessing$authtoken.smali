.class Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;
.super Ljava/lang/Object;
.source "CareAuthenticationProcessing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/lcp/CareAuthenticationProcessing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "authtoken"
.end annotation


# instance fields
.field public access_token:Ljava/lang/String;

.field public expiration_date:Ljava/util/Date;

.field public refresh_token:Ljava/lang/String;

.field final synthetic this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;


# direct methods
.method private constructor <init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;->this$0:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Lorg/readium/sdk/lcp/CareAuthenticationProcessing$1;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing$authtoken;-><init>(Lorg/readium/sdk/lcp/CareAuthenticationProcessing;)V

    return-void
.end method
