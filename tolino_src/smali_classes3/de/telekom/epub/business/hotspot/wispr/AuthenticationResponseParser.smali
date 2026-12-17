.class public Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;
.super Lde/telekom/epub/business/hotspot/wispr/WisprParser;
.source "AuthenticationResponseParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;
    }
.end annotation


# instance fields
.field private mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

.field private mLogoffURL:Ljava/lang/String;

.field private mLogoffURLParsed:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;-><init>()V

    const-string v0, ""

    .line 36
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURLParsed:Ljava/lang/String;

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURL:Ljava/lang/String;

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

    .line 44
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->characters([CII)V

    .line 45
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    if-eqz v0, :cond_0

    .line 46
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 47
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->logoffurl:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 48
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURLParsed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURLParsed:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public endDocument()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 57
    invoke-super {p0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->endDocument()V

    .line 60
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getResponseCode()I

    move-result v0

    sget-object v1, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/ResponseCode;

    invoke-virtual {v1}, Lde/telekom/epub/business/hotspot/wispr/ResponseCode;->getCode()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURLParsed:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURL:Ljava/lang/String;

    .line 62
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    new-instance v0, Lorg/xml/sax/SAXException;

    const-string v1, "invalid LogoffURL element"

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public getLogoffURL()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mLogoffURL:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;
    .locals 1

    .line 81
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->AuthenticationResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    return-object v0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 88
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    .line 89
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 90
    iput-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    .line 91
    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->logoffurl:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 92
    sget-object p1, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;->logoffurl:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser$Element;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 99
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 100
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getLogoffURL()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 101
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/AuthenticationResponseParser;->getResponseCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "AuthenticationResponseParser(LogoffURL: %s, MessageType: %s, ResponseCode: %d)"

    .line 99
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
