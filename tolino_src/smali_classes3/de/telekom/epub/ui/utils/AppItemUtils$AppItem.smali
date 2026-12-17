.class public Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;
.super Ljava/lang/Object;
.source "AppItemUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/AppItemUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppItem"
.end annotation


# instance fields
.field private activityName:Ljava/lang/String;

.field private clickIntent:Landroid/content/Intent;

.field private imageDrawable:Landroid/graphics/drawable/Drawable;

.field private imageResourceId:I

.field private name:Ljava/lang/String;

.field private newInstall:Z

.field private packageName:Ljava/lang/String;

.field private removable:Z

.field private targetName:Ljava/lang/String;

.field private updateAvailable:Z

.field private updateMandatory:Z

.field private versionCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->imageResourceId:I

    return-void
.end method


# virtual methods
.method public getActivityName()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->activityName:Ljava/lang/String;

    return-object v0
.end method

.method public getClickIntent()Landroid/content/Intent;
    .locals 1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->clickIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public getImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->imageDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getImageResourceId()I
    .locals 1

    .line 65
    iget v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->imageResourceId:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetName()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->targetName:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionCode()I
    .locals 1

    .line 85
    iget v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->versionCode:I

    return v0
.end method

.method public isNewInstall()Z
    .locals 1

    .line 90
    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->newInstall:Z

    return v0
.end method

.method public isRemovable()Z
    .locals 1

    .line 95
    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->removable:Z

    return v0
.end method

.method public isUpdateAvailable()Z
    .locals 1

    .line 100
    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->updateAvailable:Z

    return v0
.end method

.method public isUpdateMandatory()Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->updateMandatory:Z

    return v0
.end method

.method public setActivityName(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->activityName:Ljava/lang/String;

    return-void
.end method

.method public setClickIntent(Landroid/content/Intent;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->clickIntent:Landroid/content/Intent;

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->imageDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setImageResourceId(I)V
    .locals 0

    .line 125
    iput p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->imageResourceId:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->name:Ljava/lang/String;

    return-void
.end method

.method public setNewInstall(Z)V
    .locals 0

    .line 135
    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->newInstall:Z

    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->packageName:Ljava/lang/String;

    return-void
.end method

.method public setRemovable(Z)V
    .locals 0

    .line 145
    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->removable:Z

    return-void
.end method

.method public setTargetName(Ljava/lang/String;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->targetName:Ljava/lang/String;

    return-void
.end method

.method public setUpdateAvailable(Z)V
    .locals 0

    .line 155
    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->updateAvailable:Z

    return-void
.end method

.method public setUpdateMandatory(Z)V
    .locals 0

    .line 160
    iput-boolean p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->updateMandatory:Z

    return-void
.end method

.method public setVersionCode(I)V
    .locals 0

    .line 165
    iput p1, p0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->versionCode:I

    return-void
.end method
