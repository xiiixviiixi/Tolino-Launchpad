.class Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;
.super Ljava/lang/Object;
.source "LcpHandler.java"

# interfaces
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;Ljava/util/List;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;->this$0:Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 0

    .line 88
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$1;->val$list:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    return p1
.end method
