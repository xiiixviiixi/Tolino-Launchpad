.class final enum Lde/telekom/epub/business/types/DocumentType$5;
.super Lde/telekom/epub/business/types/DocumentType;
.source "DocumentType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/types/DocumentType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 112
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/business/types/DocumentType;-><init>(Ljava/lang/String;ILde/telekom/epub/business/types/DocumentType$1;)V

    return-void
.end method


# virtual methods
.method public getFileExt()Ljava/lang/String;
    .locals 1

    const-string v0, "lcpl"

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    const-string v0, "application/vnd.readium.lcp.license.v1.0+json"

    return-object v0
.end method

.method public toInt()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method
