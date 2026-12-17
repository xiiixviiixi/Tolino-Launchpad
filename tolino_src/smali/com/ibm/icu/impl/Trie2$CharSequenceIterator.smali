.class public Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;
.super Ljava/lang/Object;
.source "Trie2.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Lj$/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/Trie2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CharSequenceIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/ibm/icu/impl/Trie2$CharSequenceValues;",
        ">;"
    }
.end annotation


# instance fields
.field private fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

.field private index:I

.field private text:Ljava/lang/CharSequence;

.field private textLength:I

.field final synthetic this$0:Lcom/ibm/icu/impl/Trie2;


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/Trie2;Ljava/lang/CharSequence;I)V
    .locals 0

    .line 541
    iput-object p1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->this$0:Lcom/ibm/icu/impl/Trie2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 550
    new-instance p1, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    invoke-direct {p1}, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;-><init>()V

    iput-object p1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    .line 542
    iput-object p2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->text:Ljava/lang/CharSequence;

    .line 543
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->textLength:I

    .line 544
    invoke-virtual {p0, p3}, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->set(I)V

    return-void
.end method


# virtual methods
.method public synthetic forEachRemaining(Lj$/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-TE;>;)V"
        }
    .end annotation

    invoke-static {p0, p1}, Lj$/util/Iterator$-CC;->$default$forEachRemaining(Ljava/util/Iterator;Lj$/util/function/Consumer;)V

    return-void
.end method

.method public synthetic forEachRemaining(Ljava/util/function/Consumer;)V
    .locals 0

    invoke-static {p1}, L$r8$wrapper$java$util$function$Consumer$-V-WRP;->convert(Ljava/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->forEachRemaining(Lj$/util/function/Consumer;)V

    return-void
.end method

.method public final hasNext()Z
    .locals 2

    .line 562
    iget v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    iget v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->textLength:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final hasPrevious()Z
    .locals 1

    .line 567
    iget v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lcom/ibm/icu/impl/Trie2$CharSequenceValues;
    .locals 4

    .line 572
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->text:Ljava/lang/CharSequence;

    iget v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    invoke-static {v0, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 573
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->this$0:Lcom/ibm/icu/impl/Trie2;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/Trie2;->get(I)I

    move-result v1

    .line 575
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iget v3, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    iput v3, v2, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->index:I

    .line 576
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iput v0, v2, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->codePoint:I

    .line 577
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iput v1, v2, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->value:I

    .line 578
    iget v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    const/high16 v2, 0x10000

    if-lt v0, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 580
    iput v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    .line 582
    :cond_0
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 537
    invoke-virtual {p0}, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->next()Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    move-result-object v0

    return-object v0
.end method

.method public previous()Lcom/ibm/icu/impl/Trie2$CharSequenceValues;
    .locals 4

    .line 587
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->text:Ljava/lang/CharSequence;

    iget v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    invoke-static {v0, v1}, Ljava/lang/Character;->codePointBefore(Ljava/lang/CharSequence;I)I

    move-result v0

    .line 588
    iget-object v1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->this$0:Lcom/ibm/icu/impl/Trie2;

    invoke-virtual {v1, v0}, Lcom/ibm/icu/impl/Trie2;->get(I)I

    move-result v1

    .line 589
    iget v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    const/high16 v3, 0x10000

    if-lt v0, v3, :cond_0

    add-int/lit8 v2, v2, -0x1

    .line 591
    iput v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    .line 593
    :cond_0
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iget v3, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    iput v3, v2, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->index:I

    .line 594
    iget-object v2, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iput v0, v2, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->codePoint:I

    .line 595
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    iput v1, v0, Lcom/ibm/icu/impl/Trie2$CharSequenceValues;->value:I

    .line 596
    iget-object v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->fResults:Lcom/ibm/icu/impl/Trie2$CharSequenceValues;

    return-object v0
.end method

.method public remove()V
    .locals 2

    .line 605
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Trie2.CharSequenceIterator does not support remove()."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public set(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 554
    iget v0, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->textLength:I

    if-gt p1, v0, :cond_0

    .line 557
    iput p1, p0, Lcom/ibm/icu/impl/Trie2$CharSequenceIterator;->index:I

    return-void

    .line 555
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
