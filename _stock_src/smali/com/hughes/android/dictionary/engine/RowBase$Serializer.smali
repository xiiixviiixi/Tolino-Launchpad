.class Lcom/hughes/android/dictionary/engine/RowBase$Serializer;
.super Ljava/lang/Object;
.source "RowBase.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/RowBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Serializer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "Lcom/hughes/android/dictionary/engine/RowBase;",
        ">;"
    }
.end annotation


# instance fields
.field final index:Lcom/hughes/android/dictionary/engine/Index;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->index:Lcom/hughes/android/dictionary/engine/Index;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/RowBase;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->readByte()B

    move-result v0

    if-nez v0, :cond_0

    .line 149
    new-instance v0, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p1, p2, v1}, Lcom/hughes/android/dictionary/engine/PairEntry$Row;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 153
    new-instance v0, Lcom/hughes/android/dictionary/engine/TextEntry$Row;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p1, p2, v1}, Lcom/hughes/android/dictionary/engine/TextEntry$Row;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    return-object v0

    :cond_2
    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 155
    new-instance v0, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->index:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, p1, p2, v1}, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;)V

    return-object v0

    .line 157
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid rowType:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 151
    :cond_4
    :goto_0
    new-instance v2, Lcom/hughes/android/dictionary/engine/TokenRow;

    iget-object v3, p0, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->index:Lcom/hughes/android/dictionary/engine/Index;

    if-ne v0, v1, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    invoke-direct {v2, p1, p2, v3, v1}, Lcom/hughes/android/dictionary/engine/TokenRow;-><init>(Ljava/io/RandomAccessFile;ILcom/hughes/android/dictionary/engine/Index;Z)V

    return-object v2
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/RowBase;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/RowBase;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    instance-of v0, p2, Lcom/hughes/android/dictionary/engine/PairEntry$Row;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeByte(I)V

    goto :goto_1

    .line 164
    :cond_0
    instance-of v0, p2, Lcom/hughes/android/dictionary/engine/TokenRow;

    if-eqz v0, :cond_2

    .line 165
    move-object v0, p2

    check-cast v0, Lcom/hughes/android/dictionary/engine/TokenRow;

    .line 166
    iget-boolean v0, v0, Lcom/hughes/android/dictionary/engine/TokenRow;->hasMainEntry:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeByte(I)V

    goto :goto_1

    .line 167
    :cond_2
    instance-of v0, p2, Lcom/hughes/android/dictionary/engine/TextEntry$Row;

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    .line 168
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeByte(I)V

    goto :goto_1

    .line 169
    :cond_3
    instance-of v0, p2, Lcom/hughes/android/dictionary/engine/HtmlEntry$Row;

    if-eqz v0, :cond_4

    const/4 v0, 0x4

    .line 170
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeByte(I)V

    .line 172
    :cond_4
    :goto_1
    iget p2, p2, Lcom/hughes/android/dictionary/engine/RowBase;->referenceIndex:I

    invoke-virtual {p1, p2}, Ljava/io/RandomAccessFile;->writeInt(I)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    check-cast p2, Lcom/hughes/android/dictionary/engine/RowBase;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/RowBase$Serializer;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/RowBase;)V

    return-void
.end method
