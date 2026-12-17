.class public Lde/telekom/epub/ui/PosMode/ConfigText;
.super Ljava/lang/Object;
.source "ConfigText.java"


# instance fields
.field private color:I

.field private size:I

.field private text:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private textAriveTime:I

.field private textLeaveTime:I

.field private textPosX:I

.field private textPosY:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getColor()I
    .locals 1

    .line 72
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->color:I

    return v0
.end method

.method public getSize()I
    .locals 1

    .line 64
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->size:I

    return v0
.end method

.method public getText()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->text:Ljava/util/Map;

    return-object v0
.end method

.method public getTextAriveTime()I
    .locals 1

    .line 48
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textAriveTime:I

    return v0
.end method

.method public getTextLeaveTime()I
    .locals 1

    .line 56
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textLeaveTime:I

    return v0
.end method

.method public getTextPosX()I
    .locals 1

    .line 32
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textPosX:I

    return v0
.end method

.method public getTextPosY()I
    .locals 1

    .line 40
    iget v0, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textPosY:I

    return v0
.end method

.method public setColor(I)V
    .locals 0

    .line 76
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->color:I

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 68
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->size:I

    return-void
.end method

.method public setText(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->text:Ljava/util/Map;

    return-void
.end method

.method public setTextAriveTime(I)V
    .locals 0

    .line 52
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textAriveTime:I

    return-void
.end method

.method public setTextLeaveTime(I)V
    .locals 0

    .line 60
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textLeaveTime:I

    return-void
.end method

.method public setTextPosX(I)V
    .locals 0

    .line 36
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textPosX:I

    return-void
.end method

.method public setTextPosY(I)V
    .locals 0

    .line 44
    iput p1, p0, Lde/telekom/epub/ui/PosMode/ConfigText;->textPosY:I

    return-void
.end method
