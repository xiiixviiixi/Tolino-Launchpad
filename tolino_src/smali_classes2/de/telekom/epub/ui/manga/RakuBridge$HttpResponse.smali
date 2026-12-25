.class final Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;
.super Ljava/lang/Object;
.source "RakuBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/RakuBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HttpResponse"
.end annotation


# instance fields
.field code:I

.field contentLength:J

.field in:Ljava/io/InputStream;

.field lastModified:Ljava/lang/String;

.field socket:Ljava/net/Socket;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 490
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 493
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->contentLength:J

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/manga/RakuBridge$1;)V
    .registers 2

    .line 490
    invoke-direct {p0}, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_9

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception v0

    .line 499
    :cond_9
    :goto_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuBridge$HttpResponse;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_12

    :try_start_d
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    goto :goto_12

    :catchall_11
    move-exception v0

    .line 500
    :cond_12
    :goto_12
    return-void
.end method
