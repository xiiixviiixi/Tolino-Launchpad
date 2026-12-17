.class public Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;
.super Ljava/lang/Object;
.source "UserNotificationData.java"


# instance fields
.field action:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "action"
    .end annotation
.end field

.field deviceId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "device_id"
    .end annotation
.end field

.field stableBookId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "stable_book_id"
    .end annotation
.end field

.field tolinoBookshelfId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "tolino_bookshelf_id"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->tolinoBookshelfId:Ljava/lang/String;

    .line 21
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->stableBookId:Ljava/lang/String;

    .line 22
    iput-object p3, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->deviceId:Ljava/lang/String;

    .line 23
    iput-object p4, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->action:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAction()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->action:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getStableBookId()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->stableBookId:Ljava/lang/String;

    return-object v0
.end method

.method public getTolinoBookshelfId()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->tolinoBookshelfId:Ljava/lang/String;

    return-object v0
.end method

.method public setAction(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->action:Ljava/lang/String;

    return-void
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setStableBookId(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->stableBookId:Ljava/lang/String;

    return-void
.end method

.method public setTolinoBookshelfId(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->tolinoBookshelfId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserNotificationData{tolinoBookshelfId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->tolinoBookshelfId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", stableBookId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->stableBookId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", deviceId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->deviceId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", action=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;->action:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
