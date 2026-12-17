.class Lcom/ibm/icu/text/CollatorServiceShim$CService$1CollatorFactory;
.super Lcom/ibm/icu/impl/ICULocaleService$ICUResourceBundleFactory;
.source "CollatorServiceShim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ibm/icu/text/CollatorServiceShim$CService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CollatorFactory"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ibm/icu/text/CollatorServiceShim$CService;


# direct methods
.method constructor <init>(Lcom/ibm/icu/text/CollatorServiceShim$CService;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/ibm/icu/text/CollatorServiceShim$CService$1CollatorFactory;->this$0:Lcom/ibm/icu/text/CollatorServiceShim$CService;

    const-string p1, "com/ibm/icu/impl/data/icudt48b/coll"

    .line 118
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/ICULocaleService$ICUResourceBundleFactory;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected handleCreate(Lcom/ibm/icu/util/ULocale;ILcom/ibm/icu/impl/ICUService;)Ljava/lang/Object;
    .locals 0

    .line 122
    new-instance p2, Lcom/ibm/icu/text/RuleBasedCollator;

    invoke-direct {p2, p1}, Lcom/ibm/icu/text/RuleBasedCollator;-><init>(Lcom/ibm/icu/util/ULocale;)V

    return-object p2
.end method
