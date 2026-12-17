.class public Lcom/hughes/util/raf/UniformRAFListTest;
.super Ljunit/framework/TestCase;
.source "UniformRAFListTest.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljunit/framework/TestCase;-><init>()V

    return-void
.end method


# virtual methods
.method public testEmptyList()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "asdf"

    .line 57
    invoke-static {v0, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 59
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "Hello World!"

    .line 61
    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 62
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 63
    sget-object v3, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    invoke-static {v1, v2, v3}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V

    const-string v3, "Goodbye World!"

    .line 64
    invoke-virtual {v1, v3}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    .line 66
    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 67
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    sget-object v0, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    .line 69
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v4

    .line 68
    invoke-static {v1, v0, v4, v5}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    .line 70
    invoke-static {v2, v0}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    invoke-virtual {v0}, Lcom/hughes/util/raf/RAFList;->getEndOffset()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 72
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public testFileList()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    sget-object v0, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    const-string v1, "asdf"

    .line 33
    invoke-static {v1, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 34
    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    .line 35
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "Hello World!"

    .line 37
    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-string v3, "1aaa"

    const-string v4, "1bca"

    const-string v5, "1def"

    .line 38
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "2aabc"

    const-string v5, "2abcd"

    const-string v6, "2adef"

    .line 39
    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x6

    .line 40
    invoke-static {v2, v3, v0, v5}, Lcom/hughes/util/raf/UniformRAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;I)V

    const/4 v5, 0x7

    .line 41
    invoke-static {v2, v4, v0, v5}, Lcom/hughes/util/raf/UniformRAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;I)V

    const-string v5, "Goodbye World!"

    .line 42
    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-wide/16 v6, 0x0

    .line 44
    invoke-virtual {v2, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 45
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v6

    .line 46
    invoke-static {v2, v0, v6, v7}, Lcom/hughes/util/raf/UniformRAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/UniformRAFList;

    move-result-object v1

    .line 48
    invoke-static {v3, v1}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    invoke-virtual {v1}, Lcom/hughes/util/raf/UniformRAFList;->getEndOffset()J

    move-result-wide v6

    .line 49
    invoke-static {v2, v0, v6, v7}, Lcom/hughes/util/raf/UniformRAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/UniformRAFList;

    move-result-object v0

    .line 51
    invoke-static {v4, v0}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    invoke-virtual {v0}, Lcom/hughes/util/raf/UniformRAFList;->getEndOffset()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 53
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/hughes/util/raf/UniformRAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
