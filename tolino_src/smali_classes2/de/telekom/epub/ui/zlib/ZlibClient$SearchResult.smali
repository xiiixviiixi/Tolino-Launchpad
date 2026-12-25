.class final Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;
.super Ljava/lang/Object;
.source "ZlibClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/zlib/ZlibClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SearchResult"
.end annotation


# instance fields
.field books:Lorg/json/JSONArray;

.field error:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    const-string v0, ""

    iput-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    return-void
.end method
