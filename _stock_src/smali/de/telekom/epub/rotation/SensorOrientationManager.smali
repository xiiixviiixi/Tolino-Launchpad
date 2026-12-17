.class public Lde/telekom/epub/rotation/SensorOrientationManager;
.super Ljava/lang/Object;
.source "SensorOrientationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;
    }
.end annotation


# static fields
.field private static manager:Lde/telekom/epub/rotation/SensorOrientationManager;


# instance fields
.field private eventListener:Landroid/hardware/SensorEventListener;

.field private isInReadingMode:Z

.field private isInSystemMode:Z

.field private lastUsedOrientation:I

.field private lastUsedSystemScreenOrientation:I

.field private listener:Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

.field private sensorManager:Landroid/hardware/SensorManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    .line 28
    iput-boolean v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    const/4 v0, 0x1

    .line 30
    iput v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedSystemScreenOrientation:I

    .line 31
    iput v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedOrientation:I

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/rotation/SensorOrientationManager;Landroid/hardware/SensorEvent;)I
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->calculateNewOrientation(Landroid/hardware/SensorEvent;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/rotation/SensorOrientationManager;)I
    .locals 0

    .line 20
    iget p0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedOrientation:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/rotation/SensorOrientationManager;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/rotation/SensorOrientationManager;)I
    .locals 0

    .line 20
    iget p0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedSystemScreenOrientation:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/rotation/SensorOrientationManager;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/rotation/SensorOrientationManager;I)Z
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->isAPortraitOrientation(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lde/telekom/epub/rotation/SensorOrientationManager;)Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;
    .locals 0

    .line 20
    iget-object p0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->listener:Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

    return-object p0
.end method

.method private calculateNewOrientation(Landroid/hardware/SensorEvent;)I
    .locals 7

    .line 114
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    const/high16 v1, 0x42960000    # 75.0f

    if-eqz v0, :cond_0

    const/high16 v0, 0x42960000    # 75.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40900000    # 4.5f

    .line 115
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v1, 0x40b00000    # 5.5f

    .line 117
    :goto_1
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    .line 118
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v4, 0x1

    aget p1, p1, v4

    .line 120
    iget v5, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedOrientation:I

    cmpg-float v6, v2, v0

    if-gez v6, :cond_4

    neg-float v6, v0

    cmpl-float v6, v2, v6

    if-lez v6, :cond_4

    cmpl-float v6, p1, v1

    if-gtz v6, :cond_2

    neg-float v6, v1

    cmpg-float v6, p1, v6

    if-gez v6, :cond_4

    :cond_2
    cmpl-float v6, p1, v1

    if-lez v6, :cond_3

    goto :goto_2

    :cond_3
    neg-float v4, v1

    cmpg-float v4, p1, v4

    if-gez v4, :cond_4

    const/16 v4, 0x9

    goto :goto_2

    :cond_4
    move v4, v5

    :goto_2
    cmpg-float v5, p1, v0

    if-gez v5, :cond_7

    neg-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_7

    cmpl-float p1, v2, v1

    if-gtz p1, :cond_5

    neg-float p1, v1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_7

    :cond_5
    cmpl-float p1, v2, v1

    if-lez p1, :cond_6

    goto :goto_3

    :cond_6
    neg-float p1, v1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_7

    const/16 v3, 0x8

    goto :goto_3

    :cond_7
    move v3, v4

    :goto_3
    return v3
.end method

.method public static getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;
    .locals 1

    .line 34
    sget-object v0, Lde/telekom/epub/rotation/SensorOrientationManager;->manager:Lde/telekom/epub/rotation/SensorOrientationManager;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lde/telekom/epub/rotation/SensorOrientationManager;

    invoke-direct {v0, p0}, Lde/telekom/epub/rotation/SensorOrientationManager;-><init>(Landroid/content/Context;)V

    sput-object v0, Lde/telekom/epub/rotation/SensorOrientationManager;->manager:Lde/telekom/epub/rotation/SensorOrientationManager;

    .line 37
    :cond_0
    sget-object p0, Lde/telekom/epub/rotation/SensorOrientationManager;->manager:Lde/telekom/epub/rotation/SensorOrientationManager;

    return-object p0
.end method

.method private getSurfaceRotationFromOrientation(I)I
    .locals 1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/4 p1, 0x3

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    return v0

    :cond_3
    const/4 p1, 0x2

    return p1
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    const-string v0, "sensor"

    .line 45
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->sensorManager:Landroid/hardware/SensorManager;

    .line 47
    new-instance p1, Lde/telekom/epub/rotation/SensorOrientationManager$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/rotation/SensorOrientationManager$1;-><init>(Lde/telekom/epub/rotation/SensorOrientationManager;)V

    iput-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->eventListener:Landroid/hardware/SensorEventListener;

    return-void
.end method

.method private isALandscapeOrientation(I)Z
    .locals 1

    if-eqz p1, :cond_1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private isAPortraitOrientation(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/16 v1, 0x9

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public acceptTurn(Landroid/content/Context;IZ)V
    .locals 1

    if-nez p3, :cond_0

    .line 70
    invoke-direct {p0, p2}, Lde/telekom/epub/rotation/SensorOrientationManager;->isAPortraitOrientation(I)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 71
    :cond_0
    iput p2, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedSystemScreenOrientation:I

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 73
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-direct {p0, p2}, Lde/telekom/epub/rotation/SensorOrientationManager;->getSurfaceRotationFromOrientation(I)I

    move-result p3

    goto :goto_0

    :cond_1
    move p3, p2

    :goto_0
    const-string/jumbo v0, "user_rotation"

    .line 72
    invoke-static {p1, v0, p3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 76
    :cond_2
    iput p2, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedOrientation:I

    return-void
.end method

.method public getLastUsedOrientation()I
    .locals 1

    .line 152
    iget v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedOrientation:I

    return v0
.end method

.method public getLastUsedSystemScreenOrientation()I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 147
    iget v1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedSystemScreenOrientation:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "getLastUsedSystemScreenOrientation() returning %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 148
    iget v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->lastUsedSystemScreenOrientation:I

    return v0
.end method

.method public isInReadingMode()Z
    .locals 1

    .line 164
    iget-boolean v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    return v0
.end method

.method public isInSystemMode()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    return v0
.end method

.method public isNot180Rotation(II)Z
    .locals 1

    .line 178
    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->isAPortraitOrientation(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lde/telekom/epub/rotation/SensorOrientationManager;->isALandscapeOrientation(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->isALandscapeOrientation(I)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0, p2}, Lde/telekom/epub/rotation/SensorOrientationManager;->isAPortraitOrientation(I)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public pauseSensorManager()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 108
    iget-boolean v1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "pause Sensor manager in readingmode: %s systemmode: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->sensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->eventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public setInReadingMode(Z)V
    .locals 0

    .line 168
    iput-boolean p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    return-void
.end method

.method public setInSystemMode(Z)V
    .locals 0

    .line 160
    iput-boolean p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    return-void
.end method

.method public startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;I)V
    .locals 2

    .line 103
    iput-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->listener:Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

    .line 104
    iget-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->sensorManager:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->eventListener:Landroid/hardware/SensorEventListener;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    invoke-virtual {p1, v0, v1, p2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;ZZ)V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 95
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string/jumbo v1, "start Sensor manager in readingmode: %s systemmode: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 96
    iput-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->listener:Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;

    .line 97
    iput-boolean p2, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInReadingMode:Z

    .line 98
    iput-boolean p3, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->isInSystemMode:Z

    .line 99
    iget-object p1, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->sensorManager:Landroid/hardware/SensorManager;

    iget-object p2, p0, Lde/telekom/epub/rotation/SensorOrientationManager;->eventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {p1, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p3

    const/16 v0, 0x64

    invoke-virtual {p1, p2, p3, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;II)Z

    return-void
.end method
