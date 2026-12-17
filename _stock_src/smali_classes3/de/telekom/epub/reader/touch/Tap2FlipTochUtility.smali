.class public Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;
.super Ljava/lang/Object;
.source "Tap2FlipTochUtility.java"


# static fields
.field private static instance:Lde/telekom/epub/reader/touch/Tap2FlipTochUtility; = null

.field private static lastTap2FlipTime:J = -0x1L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isTap2FlipEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 22
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0xc3

    if-ne v0, v1, :cond_1

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "on received tap2Flip tap "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Tap2FlipToouchUtility"

    invoke-static {v0, p0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    sget-wide v0, Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;->lastTap2FlipTime:J

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;->lastTap2FlipTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x44c

    cmp-long p0, v0, v2

    if-lez p0, :cond_1

    .line 25
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;->lastTap2FlipTime:J

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static shouldBeRegistered()Z
    .locals 1

    .line 33
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_GSENSOR_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsTap2FlipEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
