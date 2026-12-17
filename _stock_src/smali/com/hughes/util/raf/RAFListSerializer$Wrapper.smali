.class public final Lcom/hughes/util/raf/RAFListSerializer$Wrapper;
.super Ljava/lang/Object;
.source "RAFListSerializer.java"

# interfaces
.implements Lcom/hughes/util/raf/RAFListSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hughes/util/raf/RAFListSerializer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Wrapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/hughes/util/raf/RAFListSerializer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final serializer:Lcom/hughes/util/raf/RAFSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFSerializer<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/hughes/util/raf/RAFSerializer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hughes/util/raf/RAFSerializer<",
            "TT;>;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/hughes/util/raf/RAFListSerializer$Wrapper;->serializer:Lcom/hughes/util/raf/RAFSerializer;

    return-void
.end method


# virtual methods
.method public read(Ljava/io/RandomAccessFile;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object p2, p0, Lcom/hughes/util/raf/RAFListSerializer$Wrapper;->serializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-interface {p2, p1}, Lcom/hughes/util/raf/RAFSerializer;->read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/hughes/util/raf/RAFListSerializer$Wrapper;->serializer:Lcom/hughes/util/raf/RAFSerializer;

    invoke-interface {v0, p1, p2}, Lcom/hughes/util/raf/RAFSerializer;->write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V

    return-void
.end method
