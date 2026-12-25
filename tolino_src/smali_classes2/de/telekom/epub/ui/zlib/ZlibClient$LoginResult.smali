.class final Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;
.super Ljava/lang/Object;
.source "ZlibClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/zlib/ZlibClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "LoginResult"
.end annotation


# instance fields
.field base:Ljava/lang/String;

.field email:Ljava/lang/String;

.field error:Ljava/lang/String;

.field userId:Ljava/lang/String;

.field userKey:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userId:Ljava/lang/String;

    .line 67
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->userKey:Ljava/lang/String;

    .line 68
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->email:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->base:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$LoginResult;->error:Ljava/lang/String;

    return-void
.end method
