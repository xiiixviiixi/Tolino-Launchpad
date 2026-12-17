.class public final Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;
.super Ljava/lang/Object;
.source "RMSelectionInfo.java"


# instance fields
.field private bottom:F

.field private endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private index:I

.field private left:F

.field private newSelBottom:F

.field private newSelEndX:F

.field private newSelEndY:F

.field private newSelLeft:F

.field private newSelRight:F

.field private newSelStartX:F

.field private newSelStartY:F

.field private newSelTop:F

.field private newSelection:Ljava/nio/ByteBuffer;

.field private oldSelBottom:F

.field private oldSelLeft:F

.field private oldSelOnRightSide:Z

.field private oldSelRight:F

.field private oldSelTop:F

.field private oldSelection:Ljava/nio/ByteBuffer;

.field private onRightSide:Z

.field private right:F

.field private startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

.field private top:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finalize()V
    .locals 2

    .line 43
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 45
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 47
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    .line 48
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 49
    iput-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    :cond_1
    return-void
.end method

.method public getBottom()F
    .locals 1

    .line 60
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->bottom:F

    return v0
.end method

.method public getEndLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 80
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->index:I

    return v0
.end method

.method public getLeft()F
    .locals 1

    .line 90
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->left:F

    return v0
.end method

.method public getNewSelBottom()F
    .locals 1

    .line 100
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelBottom:F

    return v0
.end method

.method public getNewSelEndX()F
    .locals 1

    .line 120
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndX:F

    return v0
.end method

.method public getNewSelEndY()F
    .locals 1

    .line 130
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndY:F

    return v0
.end method

.method public getNewSelLeft()F
    .locals 1

    .line 140
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelLeft:F

    return v0
.end method

.method public getNewSelRight()F
    .locals 1

    .line 150
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelRight:F

    return v0
.end method

.method public getNewSelStartX()F
    .locals 1

    .line 160
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartX:F

    return v0
.end method

.method public getNewSelStartY()F
    .locals 1

    .line 170
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartY:F

    return v0
.end method

.method public getNewSelTop()F
    .locals 1

    .line 180
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelTop:F

    return v0
.end method

.method public getNewSelection()Ljava/nio/ByteBuffer;
    .locals 1

    .line 110
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelection:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getOldSelBottom()F
    .locals 1

    .line 190
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelBottom:F

    return v0
.end method

.method public getOldSelLeft()F
    .locals 1

    .line 210
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelLeft:F

    return v0
.end method

.method public getOldSelRight()F
    .locals 1

    .line 220
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelRight:F

    return v0
.end method

.method public getOldSelTop()F
    .locals 1

    .line 230
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelTop:F

    return v0
.end method

.method public getOldSelection()Ljava/nio/ByteBuffer;
    .locals 1

    .line 200
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelection:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getRight()F
    .locals 1

    .line 240
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->right:F

    return v0
.end method

.method public getStartLoc()Lde/telekom/epub/dom/rmsdk/RMLocation;
    .locals 1

    .line 250
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-object v0
.end method

.method public getTop()F
    .locals 1

    .line 260
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->top:F

    return v0
.end method

.method public isOldSelOnRightSide()Z
    .locals 1

    .line 270
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelOnRightSide:Z

    return v0
.end method

.method public isOnRightSide()Z
    .locals 1

    .line 280
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->onRightSide:Z

    return v0
.end method

.method public setBottom(F)V
    .locals 0

    .line 291
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->bottom:F

    return-void
.end method

.method public setEndLoc(J)V
    .locals 1

    .line 302
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    .line 303
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    goto :goto_0

    .line 305
    :cond_0
    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->setPeerAddress(J)V

    :goto_0
    return-void
.end method

.method public setEndLoc(Lde/telekom/epub/dom/rmsdk/RMLocation;)V
    .locals 0

    .line 317
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 328
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->index:I

    return-void
.end method

.method public setLeft(F)V
    .locals 0

    .line 339
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->left:F

    return-void
.end method

.method public setNewSelBottom(F)V
    .locals 0

    .line 350
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelBottom:F

    return-void
.end method

.method public setNewSelEndX(F)V
    .locals 0

    .line 372
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndX:F

    return-void
.end method

.method public setNewSelEndY(F)V
    .locals 0

    .line 383
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndY:F

    return-void
.end method

.method public setNewSelLeft(F)V
    .locals 0

    .line 394
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelLeft:F

    return-void
.end method

.method public setNewSelRight(F)V
    .locals 0

    .line 405
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelRight:F

    return-void
.end method

.method public setNewSelStartX(F)V
    .locals 0

    .line 416
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartX:F

    return-void
.end method

.method public setNewSelStartY(F)V
    .locals 0

    .line 427
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartY:F

    return-void
.end method

.method public setNewSelTop(F)V
    .locals 0

    .line 438
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelTop:F

    return-void
.end method

.method public setNewSelection(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelection:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setOldSelBottom(F)V
    .locals 0

    .line 449
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelBottom:F

    return-void
.end method

.method public setOldSelLeft(F)V
    .locals 0

    .line 471
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelLeft:F

    return-void
.end method

.method public setOldSelOnRightSide(Z)V
    .locals 0

    .line 482
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelOnRightSide:Z

    return-void
.end method

.method public setOldSelRight(F)V
    .locals 0

    .line 493
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelRight:F

    return-void
.end method

.method public setOldSelTop(F)V
    .locals 0

    .line 504
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelTop:F

    return-void
.end method

.method public setOldSelection(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 460
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelection:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setOnRightSide(Z)V
    .locals 0

    .line 515
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->onRightSide:Z

    return-void
.end method

.method public setRight(F)V
    .locals 0

    .line 526
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->right:F

    return-void
.end method

.method public setStartLoc(J)V
    .locals 1

    .line 537
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    .line 538
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    goto :goto_0

    .line 540
    :cond_0
    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->setPeerAddress(J)V

    :goto_0
    return-void
.end method

.method public setStartLoc(Lde/telekom/epub/dom/rmsdk/RMLocation;)V
    .locals 0

    .line 552
    iput-object p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    return-void
.end method

.method public setTop(F)V
    .locals 0

    .line 563
    iput p1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->top:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 569
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RMSelectionInfo [index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", startLoc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->startLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", endLoc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->endLoc:Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", left="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->left:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->top:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", right="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->right:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", bottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->bottom:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", onRightSide="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->onRightSide:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelection:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelLeft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelLeft:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelTop:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelRight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelRight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelBottom:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", oldSelOnRightSide="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->oldSelOnRightSide:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newSelection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelection:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", newSelLeft="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelLeft:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelTop:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelRight="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelRight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelBottom:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelStartX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelStartY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelStartY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelEndX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", newSelEndY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;->newSelEndY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
