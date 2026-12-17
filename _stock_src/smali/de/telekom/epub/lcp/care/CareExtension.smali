.class public Lde/telekom/epub/lcp/care/CareExtension;
.super Ljava/lang/Object;
.source "CareExtension.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;
    }
.end annotation


# static fields
.field private static final CARE_TOKENS_PREF_KEY:Ljava/lang/String; = "CareAuthenticationTokens"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final bookPath:Ljava/lang/String;

.field private careAuthenticationProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

.field private context:Landroid/content/Context;

.field private final deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

.field private final lcpService:Lorg/readium/sdk/lcp/Service;

.field private final license:Lorg/readium/sdk/lcp/License;

.field private loginDailog:Lde/telekom/epub/lcp/care/CareLoginDialog;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p5

    iput-object p5, p0, Lde/telekom/epub/lcp/care/CareExtension;->LOG_TAG:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension;->context:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lde/telekom/epub/lcp/care/CareExtension;->lcpService:Lorg/readium/sdk/lcp/Service;

    .line 47
    iput-object p3, p0, Lde/telekom/epub/lcp/care/CareExtension;->bookPath:Ljava/lang/String;

    .line 48
    iput-object p4, p0, Lde/telekom/epub/lcp/care/CareExtension;->license:Lorg/readium/sdk/lcp/License;

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/CareExtension;->initDeviceIdManager()Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareExtension;->deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/lcp/care/CareExtension;)Lde/telekom/epub/lcp/care/CareLoginDialog;
    .locals 0

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/CareExtension;->getCareAuthDialog()Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/lcp/care/CareExtension;)Landroid/content/Context;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareExtension;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareExtension;->careAuthenticationProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareExtension;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/lcp/care/CareExtension;)Lorg/readium/sdk/lcp/License;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareExtension;->license:Lorg/readium/sdk/lcp/License;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/lcp/care/CareExtension;)Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareExtension;->bookPath:Ljava/lang/String;

    return-object p0
.end method

.method public static deleteCareTokenPreferences(Landroid/content/Context;)V
    .locals 2

    const-string v0, "CareAuthenticationTokens"

    const/4 v1, 0x0

    .line 111
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private getCareAuthDialog()Lde/telekom/epub/lcp/care/CareLoginDialog;
    .locals 3

    .line 115
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareExtension;->loginDailog:Lde/telekom/epub/lcp/care/CareLoginDialog;

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareExtension;->context:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareExtension;->careAuthenticationProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    iget-object v2, p0, Lde/telekom/epub/lcp/care/CareExtension;->license:Lorg/readium/sdk/lcp/License;

    invoke-virtual {v2}, Lorg/readium/sdk/lcp/License;->getCareAuthenticationHint()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/telekom/epub/lcp/care/CareLoginDialog;->getCareLoginDialog(Landroid/content/Context;Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Lde/telekom/epub/lcp/care/CareLoginDialog;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private initDeviceIdManager()Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;
    .locals 2

    .line 119
    new-instance v0, Lde/telekom/epub/lcp/LCPDeviceIDManager;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareExtension;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lde/telekom/epub/lcp/LCPDeviceIDManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method launchCareAuthenticationProcessing(Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;)V
    .locals 9

    .line 57
    new-instance v8, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareExtension;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/lcp/care/CareExtension;->lcpService:Lorg/readium/sdk/lcp/Service;

    iget-object v3, p0, Lde/telekom/epub/lcp/care/CareExtension;->bookPath:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/lcp/care/CareExtension;->license:Lorg/readium/sdk/lcp/License;

    iget-object v5, p0, Lde/telekom/epub/lcp/care/CareExtension;->deviceIDManager:Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;

    new-instance v6, Lde/telekom/epub/lcp/care/CareExtension$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/lcp/care/CareExtension$1;-><init>(Lde/telekom/epub/lcp/care/CareExtension;)V

    new-instance v7, Lde/telekom/epub/lcp/care/CareExtension$2;

    invoke-direct {v7, p0, p1}, Lde/telekom/epub/lcp/care/CareExtension$2;-><init>(Lde/telekom/epub/lcp/care/CareExtension;Lde/telekom/epub/lcp/care/CareExtension$OnCareProcessingFinishedListener;)V

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/Service;Ljava/lang/String;Lorg/readium/sdk/lcp/License;Lorg/readium/sdk/lcp/StatusDocumentProcessing$IDeviceIDManager;Lorg/readium/sdk/lcp/CredentialHandler;Lorg/readium/sdk/lcp/DoneCallback;)V

    iput-object v8, p0, Lde/telekom/epub/lcp/care/CareExtension;->careAuthenticationProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    .line 103
    invoke-virtual {v8}, Lorg/readium/sdk/lcp/CareAuthenticationProcessing;->start()V

    return-void
.end method
