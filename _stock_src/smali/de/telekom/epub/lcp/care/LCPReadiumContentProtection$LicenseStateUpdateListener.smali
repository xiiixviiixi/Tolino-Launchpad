.class public interface abstract Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;
.super Ljava/lang/Object;
.source "LCPReadiumContentProtection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "LicenseStateUpdateListener"
.end annotation


# virtual methods
.method public abstract onLicenseStateUpdateFailed()V
.end method

.method public abstract onLicenseStateUpdateNotAllowed()V
.end method

.method public abstract onLicenseStateUpdateSuccess()V
.end method
