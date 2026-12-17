.class public Lde/telekom/epub/business/hotspot/wispr/RedirectParser;
.super Lde/telekom/epub/business/hotspot/wispr/WisprParser;
.source "RedirectParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;
    }
.end annotation


# static fields
.field private static final EXPECTED_LOGIN_URL:Ljava/util/regex/Pattern;


# instance fields
.field private mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

.field private mLoginURL:Ljava/lang/String;

.field private mLoginURLParsed:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "^(https://hotspot.t-mobile.net/|https://hautdebitmobile.orange.fr:8443/|https://www.btopenzone.com:8443/).*$"

    .line 45
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->EXPECTED_LOGIN_URL:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;-><init>()V

    const-string v0, ""

    .line 37
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURLParsed:Ljava/lang/String;

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURL:Ljava/lang/String;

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

    .line 52
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->characters([CII)V

    .line 53
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    if-eqz v0, :cond_0

    .line 54
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 55
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;->loginurl:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 56
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURLParsed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURLParsed:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public endDocument()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 65
    invoke-super {p0}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->endDocument()V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURLParsed:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURL:Ljava/lang/String;

    .line 69
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->EXPECTED_LOGIN_URL:Ljava/util/regex/Pattern;

    iget-object v1, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURL:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 70
    :cond_0
    new-instance v0, Lorg/xml/sax/SAXException;

    const-string v1, "invalid LoginURL element"

    invoke-direct {v0, v1}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLoginURL()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mLoginURL:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;
    .locals 1

    .line 87
    sget-object v0, Lde/telekom/epub/business/hotspot/wispr/MessageType;->RedirectResponse:Lde/telekom/epub/business/hotspot/wispr/MessageType;

    return-object v0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/business/hotspot/wispr/WisprParser;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    .line 95
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 96
    iput-object p2, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    .line 97
    sget-object p2, Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;->loginurl:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    invoke-virtual {p2}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 98
    sget-object p1, Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;->loginurl:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->mCurrentElement:Lde/telekom/epub/business/hotspot/wispr/RedirectParser$Element;

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 105
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 106
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->getLoginURL()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->getMessageType()Lde/telekom/epub/business/hotspot/wispr/MessageType;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/wispr/RedirectParser;->getResponseCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    const-string v2, "RedirectParser(LoginURL: %s, MessageType: %s, ResponseCode: %d)"

    .line 105
    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
