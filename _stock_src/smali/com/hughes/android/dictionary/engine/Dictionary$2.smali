.class Lcom/hughes/android/dictionary/engine/Dictionary$2;
.super Ljava/lang/Object;
.source "Dictionary.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Dictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/engine/Dictionary;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary$2;->this$0:Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/HtmlEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    iget-object p2, p0, Lcom/hughes/android/dictionary/engine/Dictionary$2;->this$0:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object p2, p2, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntries:Ljava/util/List;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readInt()I

    move-result p1

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    return-object p1
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Dictionary$2;->read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/HtmlEntry;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/HtmlEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p2}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->index()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 128
    invoke-virtual {p2}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->index()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->writeInt(I)V

    return-void

    .line 127
    :cond_0
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    check-cast p2, Lcom/hughes/android/dictionary/engine/HtmlEntry;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Dictionary$2;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/HtmlEntry;)V

    return-void
.end method
