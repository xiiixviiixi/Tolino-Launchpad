.class public abstract Lde/telekom/epub/business/hotspot/wispr/WisprParser;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "WisprParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;
    }
.end annotation


# instance fields
.field private mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

.field private mMessageTypeParsed:Ljava/lang/String;

.field private mResponseCode:I

.field private mResponseCodeParsed:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    .line 43
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    .line 46
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->GatewayError:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {v0}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCode:I

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    if-eqz v0, :cond_1

    .line 52
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 53
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->messagetype:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    goto :goto_0

    .line 55
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->responsecode:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 56
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void
.end method

.method public endDocument()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    .line 66
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mMessageTypeParsed:Ljava/lang/String;

    .line 67
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/hotspot/wispr/MessageType;->getCode()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 72
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    .line 73
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCodeParsed:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCode:I

    return-void

    .line 74
    :cond_0
    new-instance v0, Lorg/xml/sax/SAXException;

    const-string v1, "invalid ResponseCode element"

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_1
    new-instance v0, Lorg/xml/sax/SAXException;

    const-string v1, "invalid MessageType element"

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;
.end method

.method public getResponseCode()I
    .locals 1

    .line 94
    iget v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mResponseCode:I

    return v0
.end method

.method public parse(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 110
    invoke-static {p1, p0}, Landroid/util/Xml;->parse(Ljava/lang/String;Lorg/xml/sax/ContentHandler;)V

    return-void

    .line 108
    :cond_0
    new-instance p1, Lorg/xml/sax/SAXException;

    const-string v0, "document is null"

    invoke-direct {p1, v0}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 117
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 118
    iput-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    .line 119
    invoke-static {}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->values()[Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    move-result-object p2

    array-length p3, p2

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_1

    aget-object v0, p2, p4

    .line 120
    invoke-virtual {v0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 121
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/WisprParser$Element;

    goto :goto_1

    :cond_0
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
