.class public Lorg/readium/sdk/android/EPub3;
.super Ljava/lang/Object;
.source "EPub3.java"


# static fields
.field private static final BUFFER_SIZE_INCREMENT:I = 0x200000

.field private static final TAG:Ljava/lang/String; = "EPub3"

.field public static m_SdkErrorHandler:Lorg/readium/sdk/android/SdkErrorHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "epub3"

    .line 46
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 176
    sput-object v0, Lorg/readium/sdk/android/EPub3;->m_SdkErrorHandler:Lorg/readium/sdk/android/SdkErrorHandler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addStringToList(Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 83
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private static appendBytesToBuffer(Ljava/nio/ByteBuffer;[B)V
    .locals 2

    .line 105
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    array-length v1, p1

    add-int/2addr v0, v1

    .line 107
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 108
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static closeBook(Lorg/readium/sdk/android/Container;)V
    .locals 0

    .line 173
    invoke-virtual {p0}, Lorg/readium/sdk/android/Container;->close()V

    return-void
.end method

.method private static createBuffer(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 92
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 94
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method private static createStringList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method private static handleSdkError(Ljava/lang/String;Z)Z
    .locals 3

    .line 182
    sget-object v0, Lorg/readium/sdk/android/EPub3;->m_SdkErrorHandler:Lorg/readium/sdk/android/SdkErrorHandler;

    if-eqz v0, :cond_0

    .line 183
    invoke-interface {v0, p0, p1}, Lorg/readium/sdk/android/SdkErrorHandler;->handleSdkError(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 186
    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "!SdkErrorHandler: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    const-string p0, "warning"

    goto :goto_0

    :cond_1
    const-string p0, "info"

    :goto_0
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static native initialize()V
.end method

.method public static native openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;
.end method

.method public static native openBookPlain(Ljava/lang/String;)Lorg/readium/sdk/android/Container;
.end method

.method public static native releaseNativePointer(J)V
.end method

.method public static native setCachePath(Ljava/lang/String;)V
.end method

.method public static native setContentFiltersRegistrationHandler(Ljava/lang/Runnable;)V
.end method

.method public static setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V
    .locals 0

    .line 178
    sput-object p0, Lorg/readium/sdk/android/EPub3;->m_SdkErrorHandler:Lorg/readium/sdk/android/SdkErrorHandler;

    return-void
.end method
