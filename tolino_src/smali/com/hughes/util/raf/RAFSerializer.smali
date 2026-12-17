.class public interface abstract Lcom/hughes/util/raf/RAFSerializer;
.super Ljava/lang/Object;
.source "RAFSerializer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hughes/util/raf/RAFSerializer$RAFSerializableSerializer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final STRING:Lcom/hughes/util/raf/RAFSerializer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hughes/util/raf/RAFSerializer<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Lcom/hughes/util/raf/RAFSerializer$1;

    invoke-direct {v0}, Lcom/hughes/util/raf/RAFSerializer$1;-><init>()V

    sput-object v0, Lcom/hughes/util/raf/RAFSerializer;->STRING:Lcom/hughes/util/raf/RAFSerializer;

    return-void
.end method


# virtual methods
.method public abstract read(Ljava/io/RandomAccessFile;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract write(Ljava/io/RandomAccessFile;Ljava/lang/Object;)V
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
.end method
