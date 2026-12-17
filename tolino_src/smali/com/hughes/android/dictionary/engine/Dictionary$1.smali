.class Lcom/hughes/android/dictionary/engine/Dictionary$1;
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
        "Lcom/hughes/android/dictionary/engine/Index;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/engine/Dictionary;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/engine/Dictionary;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/hughes/android/dictionary/engine/Dictionary$1;->this$0:Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/Index;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance p2, Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, p0, Lcom/hughes/android/dictionary/engine/Dictionary$1;->this$0:Lcom/hughes/android/dictionary/engine/Dictionary;

    invoke-direct {p2, v0, p1}, Lcom/hughes/android/dictionary/engine/Index;-><init>(Lcom/hughes/android/dictionary/engine/Dictionary;Ljava/io/RandomAccessFile;)V

    return-object p2
.end method

.method public bridge synthetic read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Dictionary$1;->read(Ljava/io/RandomAccessFile;I)Lcom/hughes/android/dictionary/engine/Index;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/Index;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    invoke-virtual {p2, p1}, Lcom/hughes/android/dictionary/engine/Index;->write(Ljava/io/RandomAccessFile;)V

    return-void
.end method

.method public bridge synthetic write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    check-cast p2, Lcom/hughes/android/dictionary/engine/Index;

    invoke-virtual {p0, p1, p2}, Lcom/hughes/android/dictionary/engine/Dictionary$1;->write(Ljava/io/RandomAccessFile;Lcom/hughes/android/dictionary/engine/Index;)V

    return-void
.end method
