.class public interface abstract Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$CheckLicenseStatus;
.super Ljava/lang/Object;
.source "LcpUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CheckLicenseStatus"
.end annotation


# virtual methods
.method public abstract cancelled()V
.end method

.method public abstract checkFailed()V
.end method

.method public abstract expired()V
.end method

.method public abstract ok(ZLjava/lang/String;)V
.end method

.method public abstract ready(Ljava/lang/String;)V
.end method

.method public abstract returned()V
.end method

.method public abstract revoked()V
.end method
