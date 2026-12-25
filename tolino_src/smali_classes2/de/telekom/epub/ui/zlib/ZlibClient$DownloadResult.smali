.class final Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;
.super Ljava/lang/Object;
.source "ZlibClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/zlib/ZlibClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DownloadResult"
.end annotation


# instance fields
.field error:Ljava/lang/String;

.field filename:Ljava/lang/String;

.field path:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->path:Ljava/lang/String;

    .line 80
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->filename:Ljava/lang/String;

    .line 81
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    return-void
.end method
