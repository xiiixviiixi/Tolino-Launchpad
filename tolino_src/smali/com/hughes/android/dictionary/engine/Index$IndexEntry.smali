.class public final Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
.super Ljava/lang/Object;
.source "Index.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Index;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IndexEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializable<",
        "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final htmlEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final index:Lcom/hughes/android/dictionary/engine/Index;

.field private final normalizedToken:Ljava/lang/String;

.field public final numRows:I

.field public final startRow:I

.field public final token:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 168
    const-class v0, Lcom/hughes/android/dictionary/engine/Index;

    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Index;Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 190
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    .line 191
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    .line 192
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v0

    iput v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    .line 193
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readBoolean()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    .line 195
    iget-object v0, p1, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget v0, v0, Lcom/hughes/android/dictionary/engine/Dictionary;->dictFileVersion:I

    const/4 v1, 0x6

    if-lt v0, v1, :cond_1

    .line 196
    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object p1, p1, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntryIndexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v0

    invoke-static {p2, p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFListSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/hughes/util/CachingList;->create(Ljava/util/List;I)Lcom/hughes/util/CachingList;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    goto :goto_1

    .line 198
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    :goto_1
    return-void
.end method

.method public constructor <init>(Lcom/hughes/android/dictionary/engine/Index;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 178
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->index:Lcom/hughes/android/dictionary/engine/Index;

    .line 181
    iput-object p2, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    .line 182
    iput-object p3, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    .line 183
    iput p4, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    .line 184
    iput p5, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    .line 185
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)Ljava/lang/String;
    .locals 0

    .line 168
    iget-object p0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public normalizedToken()Ljava/lang/String;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 215
    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "%s@%d(%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/io/RandomAccessFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 204
    iget v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->startRow:I

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 205
    iget v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->numRows:I

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeInt(I)V

    .line 206
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->token:Ljava/lang/String;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 207
    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeBoolean(Z)V

    if-eqz v0, :cond_0

    .line 209
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->normalizedToken:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->htmlEntries:Ljava/util/List;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Index;->dict:Lcom/hughes/android/dictionary/engine/Dictionary;

    iget-object v1, v1, Lcom/hughes/android/dictionary/engine/Dictionary;->htmlEntryIndexSerializer:Lcom/hughes/util/raf/RAFListSerializer;

    invoke-static {p1, v0, v1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFListSerializer;)V

    return-void
.end method
