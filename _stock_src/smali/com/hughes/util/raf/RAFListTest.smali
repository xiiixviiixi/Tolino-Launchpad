.class public Lcom/hughes/util/raf/RAFListTest;
.super Ljunit/framework/TestCase;
.source "RAFListTest.java"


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

    .line 62
    invoke-static {v0, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 64
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "Hello World!"

    .line 66
    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    .line 67
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 68
    sget-object v3, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    invoke-static {v1, v2, v3}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V

    const-string v3, "Goodbye World!"

    .line 69
    invoke-virtual {v1, v3}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-wide/16 v4, 0x0

    .line 71
    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 72
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    sget-object v0, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    .line 74
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v4

    .line 73
    invoke-static {v1, v0, v4, v5}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    .line 75
    invoke-static {v2, v0}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    invoke-virtual {v0}, Lcom/hughes/util/raf/RAFList;->getEndOffset()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 77
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public testFileList(Lcom/hughes/util/raf/RAFSerializer;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hughes/util/raf/RAFSerializer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "asdf"

    .line 38
    invoke-static {v0, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    .line 40
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "Hello World!"

    .line 42
    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-string v2, "1a"

    const-string v3, "1bc"

    const-string v4, "1def"

    .line 43
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "2aa"

    const-string v4, "2abc"

    const-string v5, "2adef"

    .line 44
    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 45
    invoke-static {v1, v2, p1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V

    .line 46
    invoke-static {v1, v3, p1}, Lcom/hughes/util/raf/RAFList;->write(Ljava/io/RandomAccessFile;Ljava/util/Collection;Lcom/hughes/util/raf/RAFSerializer;)V

    const-string v4, "Goodbye World!"

    .line 47
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->writeUTF(Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    .line 49
    invoke-virtual {v1, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 50
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getFilePointer()J

    move-result-wide v5

    .line 51
    invoke-static {v1, p1, v5, v6}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object v0

    .line 53
    invoke-static {v2, v0}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 55
    invoke-virtual {v0}, Lcom/hughes/util/raf/RAFList;->getEndOffset()J

    move-result-wide v5

    .line 54
    invoke-static {v1, p1, v5, v6}, Lcom/hughes/util/raf/RAFList;->create(Ljava/io/RandomAccessFile;Lcom/hughes/util/raf/RAFSerializer;J)Lcom/hughes/util/raf/RAFList;

    move-result-object p1

    .line 56
    invoke-static {v3, p1}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 57
    invoke-virtual {p1}, Lcom/hughes/util/raf/RAFList;->getEndOffset()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 58
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->readUTF()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/hughes/util/raf/RAFListTest;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public testFileListSerializable()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    new-instance v0, Lcom/hughes/util/raf/SerializableSerializer;

    invoke-direct {v0}, Lcom/hughes/util/raf/SerializableSerializer;-><init>()V

    invoke-virtual {p0, v0}, Lcom/hughes/util/raf/RAFListTest;->testFileList(Lcom/hughes/util/raf/RAFSerializer;)V

    return-void
.end method

.method public testFileListString()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    sget-object v0, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    invoke-virtual {p0, v0}, Lcom/hughes/util/raf/RAFListTest;->testFileList(Lcom/hughes/util/raf/RAFSerializer;)V

    return-void
.end method
