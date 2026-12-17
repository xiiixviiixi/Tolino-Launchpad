.class final Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;
.super Ljava/lang/Object;
.source "MessageFormat.java"

# interfaces
.implements Lcom/ibm/icu/text/PluralFormat$PluralSelector;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/MessageFormat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PluralSelectorProvider"
.end annotation


# instance fields
.field private locale:Lcom/ibm/icu/util/ULocale;

.field private rules:Lcom/ibm/icu/text/PluralRules;


# direct methods
.method public constructor <init>(Lcom/ibm/icu/util/ULocale;)V
    .locals 0

    .line 1943
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1944
    iput-object p1, p0, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;->locale:Lcom/ibm/icu/util/ULocale;

    return-void
.end method


# virtual methods
.method public select(D)Ljava/lang/String;
    .locals 1

    .line 1947
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;->rules:Lcom/ibm/icu/text/PluralRules;

    if-nez v0, :cond_0

    .line 1948
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;->locale:Lcom/ibm/icu/util/ULocale;

    invoke-static {v0}, Lcom/ibm/icu/text/PluralRules;->forLocale(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/text/PluralRules;

    move-result-object v0

    iput-object v0, p0, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;->rules:Lcom/ibm/icu/text/PluralRules;

    .line 1950
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/text/MessageFormat$PluralSelectorProvider;->rules:Lcom/ibm/icu/text/PluralRules;

    invoke-virtual {v0, p1, p2}, Lcom/ibm/icu/text/PluralRules;->select(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
