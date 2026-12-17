.class public interface abstract Lnet/oauth/OAuthValidator;
.super Ljava/lang/Object;
.source "OAuthValidator.java"


# virtual methods
.method public abstract validateMessage(Lnet/oauth/OAuthMessage;Lnet/oauth/OAuthAccessor;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;,
            Ljava/io/IOException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation
.end method
