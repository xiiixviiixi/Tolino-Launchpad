.class public final Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "StatusDocumentLink"
.end annotation


# instance fields
.field public final m_href:Ljava/lang/String;

.field public final m_profile:Ljava/lang/String;

.field public final m_rel:Ljava/lang/String;

.field public final m_templated:Ljava/lang/String;

.field public final m_title:Ljava/lang/String;

.field public final m_type:Ljava/lang/String;

.field final synthetic this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->this$0:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    if-nez p2, :cond_0

    move-object p2, p1

    .line 255
    :cond_0
    iput-object p2, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_rel:Ljava/lang/String;

    if-nez p3, :cond_1

    move-object p3, p1

    .line 256
    :cond_1
    iput-object p3, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_href:Ljava/lang/String;

    if-nez p4, :cond_2

    move-object p4, p1

    .line 257
    :cond_2
    iput-object p4, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_type:Ljava/lang/String;

    if-nez p5, :cond_3

    move-object p5, p1

    .line 258
    :cond_3
    iput-object p5, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_templated:Ljava/lang/String;

    if-nez p6, :cond_4

    move-object p6, p1

    .line 259
    :cond_4
    iput-object p6, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_title:Ljava/lang/String;

    if-nez p7, :cond_5

    move-object p7, p1

    .line 260
    :cond_5
    iput-object p7, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$StatusDocumentLink;->m_profile:Ljava/lang/String;

    return-void
.end method
