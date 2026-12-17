.class Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;
.super Ljava/lang/Object;
.source "ULocale.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ibm/icu/util/ULocale;->parseAcceptLanguage(Ljava/lang/String;Z)[Lcom/ibm/icu/util/ULocale;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ULocaleAcceptLanguageQ"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;",
        ">;"
    }
.end annotation


# instance fields
.field private q:D

.field private serial:D


# direct methods
.method public constructor <init>(DI)V
    .locals 0

    .line 1840
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1841
    iput-wide p1, p0, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->q:D

    int-to-double p1, p3

    .line 1842
    iput-wide p1, p0, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->serial:D

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;)I
    .locals 7

    .line 1845
    iget-wide v0, p0, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->q:D

    iget-wide v2, p1, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->q:D

    const/4 v4, -0x1

    cmpl-double v5, v0, v2

    if-lez v5, :cond_0

    return v4

    :cond_0
    const/4 v5, 0x1

    cmpg-double v6, v0, v2

    if-gez v6, :cond_1

    return v5

    .line 1850
    :cond_1
    iget-wide v0, p0, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->serial:D

    iget-wide v2, p1, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->serial:D

    cmpg-double p1, v0, v2

    if-gez p1, :cond_2

    return v4

    :cond_2
    cmpl-double p1, v0, v2

    if-lez p1, :cond_3

    return v5

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 1837
    check-cast p1, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;

    invoke-virtual {p0, p1}, Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;->compareTo(Lcom/ibm/icu/util/ULocale$1ULocaleAcceptLanguageQ;)I

    move-result p1

    return p1
.end method
