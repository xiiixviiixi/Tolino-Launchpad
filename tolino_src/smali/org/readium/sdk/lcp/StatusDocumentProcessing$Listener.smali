.class public abstract Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;
.super Ljava/lang/Object;
.source "StatusDocumentProcessing.java"

# interfaces
.implements Lorg/readium/sdk/lcp/StatusDocumentProcessing$IListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/lcp/StatusDocumentProcessing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Listener"
.end annotation


# instance fields
.field private final m_StatusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;->m_StatusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    return-void
.end method


# virtual methods
.method public onStatusDocumentProcessingComplete()V
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;->m_StatusDocumentProcessing:Lorg/readium/sdk/lcp/StatusDocumentProcessing;

    invoke-virtual {p0, v0}, Lorg/readium/sdk/lcp/StatusDocumentProcessing$Listener;->onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V

    return-void
.end method

.method public abstract onStatusDocumentProcessingComplete_(Lorg/readium/sdk/lcp/StatusDocumentProcessing;)V
.end method
