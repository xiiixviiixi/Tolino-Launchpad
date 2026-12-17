.class final enum Lde/telekom/epub/ui/types/FrameSizeType$4;
.super Lde/telekom/epub/ui/types/FrameSizeType;
.source "FrameSizeType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/types/FrameSizeType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4008
    name = null
.end annotation


# instance fields
.field private dp:I

.field private pixel:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/types/FrameSizeType;-><init>(Ljava/lang/String;ILde/telekom/epub/ui/types/FrameSizeType$1;)V

    const/4 p1, -0x1

    .line 102
    iput p1, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->pixel:I

    .line 103
    iput p1, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->dp:I

    return-void
.end method


# virtual methods
.method public toCss()Ljava/lang/String;
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "margin: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FrameSizeType$4;->toPixel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "px;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toDp()I
    .locals 3

    .line 124
    iget v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->dp:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 125
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060320

    .line 126
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dip"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 125
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->dp:I

    .line 128
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->dp:I

    return v0
.end method

.method public toPixel()I
    .locals 2

    .line 114
    iget v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->pixel:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 115
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060320

    .line 116
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->pixel:I

    .line 118
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/types/FrameSizeType$4;->pixel:I

    return v0
.end method
