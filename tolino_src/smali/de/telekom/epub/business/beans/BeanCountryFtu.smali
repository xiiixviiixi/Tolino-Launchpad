.class public Lde/telekom/epub/business/beans/BeanCountryFtu;
.super Ljava/lang/Object;
.source "BeanCountryFtu.java"


# instance fields
.field private countryCode:Ljava/lang/String;

.field private languageCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->countryCode:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->languageCode:Ljava/lang/String;

    .line 13
    iput-object p1, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->countryCode:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->languageCode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCountryCode()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->countryCode:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguageCode()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lde/telekom/epub/business/beans/BeanCountryFtu;->languageCode:Ljava/lang/String;

    return-object v0
.end method
