.class public interface abstract Lde/telekom/epub/business/hotspot/wispr/IWispr;
.super Ljava/lang/Object;
.source "IWispr.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
    }
.end annotation


# virtual methods
.method public abstract getLoginStatus(Ljava/lang/String;Landroid/content/Context;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
.end method

.method public abstract getLoginUrl(Landroid/content/Context;)Ljava/lang/String;
.end method

.method public abstract getLogoffUrl()Ljava/lang/String;
.end method

.method public abstract login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
.end method

.method public abstract logoff(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;
.end method

.method public abstract setHttpParams(Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;Ljava/lang/String;Ljava/lang/String;)V
.end method
