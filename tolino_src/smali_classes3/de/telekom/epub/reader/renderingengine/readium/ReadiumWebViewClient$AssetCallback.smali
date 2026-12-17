.class public interface abstract Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;
.super Ljava/lang/Object;
.source "ReadiumWebViewClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AssetCallback"
.end annotation


# virtual methods
.method public abstract getAsset(Ljava/lang/String;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getFontType()Lde/telekom/epub/ui/types/FontType;
.end method
