.class public Lde/telekom/epub/ui/PosMode/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field public static final CONFIG_DEFAULT_FOLDER:Ljava/lang/String; = "posdemo"

.field public static final CONFIG_DEFAULT_NAME:Ljava/lang/String; = "POS_CONFIG.txt"


# instance fields
.field private brightnessEnd:I

.field private brightnessStart:I

.field private devices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lightColorEnd:I

.field private lightColorStart:I

.field private picturePath:Ljava/lang/String;

.field private refresh:Z

.field private screenTime:I

.field private start_time:I

.field private text:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ConfigText;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Config;->picturePath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBrightnessEnd()I
    .locals 1

    .line 99
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->brightnessEnd:I

    return v0
.end method

.method public getBrightnessStart()I
    .locals 1

    .line 95
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->brightnessStart:I

    return v0
.end method

.method public getDevices()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Config;->devices:Ljava/util/List;

    return-object v0
.end method

.method public getLightColorEnd()I
    .locals 1

    .line 91
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->lightColorEnd:I

    return v0
.end method

.method public getLightColorStart()I
    .locals 1

    .line 87
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->lightColorStart:I

    return v0
.end method

.method public getPicturePath()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Config;->picturePath:Ljava/lang/String;

    return-object v0
.end method

.method public getScreenTime()I
    .locals 1

    .line 103
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->screenTime:I

    return v0
.end method

.method public getStart_time()I
    .locals 1

    .line 111
    iget v0, p0, Lde/telekom/epub/ui/PosMode/Config;->start_time:I

    return v0
.end method

.method public getText()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ConfigText;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Config;->text:Ljava/util/List;

    return-object v0
.end method

.method public isRefresh()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Config;->refresh:Z

    return v0
.end method

.method public setBrightnessEnd(I)V
    .locals 0

    .line 55
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->brightnessEnd:I

    return-void
.end method

.method public setBrightnessStart(I)V
    .locals 0

    .line 51
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->brightnessStart:I

    return-void
.end method

.method public setDevices(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Config;->devices:Ljava/util/List;

    return-void
.end method

.method public setLightColorEnd(I)V
    .locals 0

    .line 47
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->lightColorEnd:I

    return-void
.end method

.method public setLightColorStart(I)V
    .locals 0

    .line 43
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->lightColorStart:I

    return-void
.end method

.method public setPicturePath(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Config;->picturePath:Ljava/lang/String;

    return-void
.end method

.method public setRefresh(Z)V
    .locals 0

    .line 107
    iput-boolean p1, p0, Lde/telekom/epub/ui/PosMode/Config;->refresh:Z

    return-void
.end method

.method public setScreenTime(I)V
    .locals 0

    .line 59
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->screenTime:I

    return-void
.end method

.method public setStart_time(I)V
    .locals 0

    .line 67
    iput p1, p0, Lde/telekom/epub/ui/PosMode/Config;->start_time:I

    return-void
.end method

.method public setText(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/PosMode/ConfigText;",
            ">;)V"
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Config;->text:Ljava/util/List;

    return-void
.end method
