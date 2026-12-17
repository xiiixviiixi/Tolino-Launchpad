.class public Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;
.super Lde/telekom/epub/business/exceptions/BackendException;
.source "BackendRefusedDeviceUserCombinationException.java"


# static fields
.field private static final serialVersionUID:J = -0x14826e3bacaa432eL


# instance fields
.field private statusCode:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0, p2}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/String;)V

    .line 32
    iput p1, p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;->statusCode:I

    const/16 p2, 0x190

    if-ne p1, p2, :cond_0

    .line 34
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsLoggedOutDevice(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized getErrorCode()I
    .locals 1

    monitor-enter p0

    .line 42
    :try_start_0
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;->statusCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isDeviceLimitExceeded()Z
    .locals 2

    .line 52
    iget v0, p0, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;->statusCode:I

    const/16 v1, 0x196

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
