.class Lcom/ibm/icu/text/BreakCTDictionary$CompactTrieHorizontalNode;
.super Ljava/lang/Object;
.source "BreakCTDictionary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/text/BreakCTDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CompactTrieHorizontalNode"
.end annotation


# instance fields
.field ch:C

.field equal:I


# direct methods
.method constructor <init>(CI)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-char p1, p0, Lcom/ibm/icu/text/BreakCTDictionary$CompactTrieHorizontalNode;->ch:C

    .line 69
    iput p2, p0, Lcom/ibm/icu/text/BreakCTDictionary$CompactTrieHorizontalNode;->equal:I

    return-void
.end method
