.class Lcom/ibm/icu/text/TransliteratorRegistry$ResourceEntry;
.super Ljava/lang/Object;
.source "TransliteratorRegistry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/TransliteratorRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ResourceEntry"
.end annotation


# instance fields
.field public direction:I

.field public encoding:Ljava/lang/String;

.field public resource:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput-object p1, p0, Lcom/ibm/icu/text/TransliteratorRegistry$ResourceEntry;->resource:Ljava/lang/String;

    .line 224
    iput-object p2, p0, Lcom/ibm/icu/text/TransliteratorRegistry$ResourceEntry;->encoding:Ljava/lang/String;

    .line 225
    iput p3, p0, Lcom/ibm/icu/text/TransliteratorRegistry$ResourceEntry;->direction:I

    return-void
.end method
