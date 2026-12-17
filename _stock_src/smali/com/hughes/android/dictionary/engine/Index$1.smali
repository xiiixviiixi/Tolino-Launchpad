.class Lcom/hughes/android/dictionary/engine/Index$1;
.super Ljava/lang/Object;
.source "Index.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/android/dictionary/engine/Index;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFSerializer<",
        "Lcom/hughes/android/dictionary/engine/Index$IndexEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/engine/Index;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Index;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Index$1;->this$0:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    new-instance v0, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    iget-object v1, p0, Lcom/hughes/android/dictionary/engine/Index$1;->this$0:Lcom/hughes/android/dictionary/engine/Index;

    invoke-direct {v0, v1, p1}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;-><init>(Lcom/hughes/android/dictionary/engine/Index;Ljava/io/RandomAccessFile;)V

    return-object v0
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/engine/Index$1;->read(Ljava/io/RandomAccessFile;)Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    invoke-virtual {p2, p1}, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;->write(Ljava/io/RandomAccessFile;)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    check-cast p2, Lcom/hughes/android/dictionary/engine/Index$IndexEntry;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Index$1;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/Index$IndexEntry;)V

    return-void
.end method
