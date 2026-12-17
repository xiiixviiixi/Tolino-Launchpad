.class public Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;
.super Ljava/lang/Object;
.source "DeviceRegistrationData.java"


# instance fields
.field private deviceId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "device_id"
    .end annotation
.end field

.field private model:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "model"
    .end annotation
.end field

.field private os:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "os"
    .end annotation
.end field

.field private tolinoBookshelfId:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "tolino_bookshelf_id"
    .end annotation
.end field

.field private vendor:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "vendor"
    .end annotation
.end field

.field private version:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "version"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->tolinoBookshelfId:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->deviceId:Ljava/lang/String;

    .line 28
    iput-object p3, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->vendor:Ljava/lang/String;

    .line 29
    iput-object p4, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->version:Ljava/lang/String;

    .line 30
    iput-object p5, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->model:Ljava/lang/String;

    .line 31
    iput-object p6, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->os:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDeviceId()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->model:Ljava/lang/String;

    return-object v0
.end method

.method public getOs()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->os:Ljava/lang/String;

    return-object v0
.end method

.method public getTolinoBookshelfId()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->tolinoBookshelfId:Ljava/lang/String;

    return-object v0
.end method

.method public getVendor()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->vendor:Ljava/lang/String;

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->version:Ljava/lang/String;

    return-object v0
.end method

.method public setDeviceId(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->deviceId:Ljava/lang/String;

    return-void
.end method

.method public setModel(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->model:Ljava/lang/String;

    return-void
.end method

.method public setOs(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->os:Ljava/lang/String;

    return-void
.end method

.method public setTolinoBookshelfId(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->tolinoBookshelfId:Ljava/lang/String;

    return-void
.end method

.method public setVendor(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->vendor:Ljava/lang/String;

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->version:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DeviceRegistrationData{tolinoBookshelfId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->tolinoBookshelfId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", deviceId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->deviceId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", vendor=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->vendor:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", version=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->version:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", model=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->model:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", os=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;->os:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
