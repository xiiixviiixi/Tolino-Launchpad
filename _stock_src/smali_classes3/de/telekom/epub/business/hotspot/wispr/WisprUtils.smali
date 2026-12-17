.class public final Lde/telekom/epub/business/hotspot/wispr/WisprUtils;
.super Ljava/lang/Object;
.source "WisprUtils.java"


# static fields
.field private static final WISPR_XML_CLOSING_TAG:Ljava/lang/String; = "</WISPAccessGatewayParam>"

.field private static final WISPR_XML_OPENING_TAG:Ljava/lang/String; = "<WISPAccessGatewayParam"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extractWisprXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/hotspot/wispr/WisprException;
        }
    .end annotation

    if-eqz p0, :cond_0

    const-string v0, "<WISPAccessGatewayParam"

    .line 36
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const-string v1, "</WISPAccessGatewayParam>"

    .line 37
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-le v0, v2, :cond_0

    if-le v1, v2, :cond_0

    add-int/lit8 v1, v1, 0x19

    .line 40
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/WisprException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "Unable to extract WISPr XML from \'%s\'"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lde/telekom/epub/business/hotspot/wispr/WisprException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
