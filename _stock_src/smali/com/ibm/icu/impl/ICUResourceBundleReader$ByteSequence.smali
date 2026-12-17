.class final Lcom/ibm/icu/impl/ICUResourceBundleReader$ByteSequence;
.super Ljava/lang/Object;
.source "ICUResourceBundleReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/ICUResourceBundleReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ByteSequence"
.end annotation


# instance fields
.field private bytes:[B

.field private offset:I


# direct methods
.method public constructor <init>([BI)V
    .locals 0

    .line 501
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 502
    iput-object p1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$ByteSequence;->bytes:[B

    .line 503
    iput p2, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$ByteSequence;->offset:I

    return-void
.end method


# virtual methods
.method public charAt(I)B
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$ByteSequence;->bytes:[B

    iget v1, p0, Lcom/ibm/icu/impl/ICUResourceBundleReader$ByteSequence;->offset:I

    add-int/2addr v1, p1

    aget-byte p1, v0, v1

    return p1
.end method
