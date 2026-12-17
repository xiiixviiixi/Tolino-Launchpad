.class public Lde/telekom/epub/utils/storage/StorageStateManager$Storage;
.super Ljava/lang/Object;
.source "StorageStateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/storage/StorageStateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Storage"
.end annotation


# instance fields
.field private lastChangeTime:J

.field private final name:Ljava/lang/String;

.field private oldState:Ljava/lang/String;

.field private readOnly:Z

.field private state:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/utils/storage/StorageStateManager;


# direct methods
.method public constructor <init>(Lde/telekom/epub/utils/storage/StorageStateManager;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->this$0:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 46
    iput-boolean p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->readOnly:Z

    .line 50
    iput-object p2, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->name:Ljava/lang/String;

    .line 52
    invoke-virtual {p0, p3}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->setState(Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    .line 53
    iput-wide p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->lastChangeTime:J

    const-string p1, "undefined"

    .line 54
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->oldState:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 65
    instance-of v0, p1, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->name:Ljava/lang/String;

    check-cast p1, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;

    iget-object p1, p1, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getLastChangeTime()J
    .locals 2

    .line 74
    iget-wide v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->lastChangeTime:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOldState()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->oldState:Ljava/lang/String;

    return-object v0
.end method

.method public getState()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    return-object v0
.end method

.method public isMounted()Z
    .locals 2

    .line 94
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    const-string v1, "mounted_ro"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isReadOnly()Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->readOnly:Z

    return v0
.end method

.method public isShared()Z
    .locals 2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    const-string v1, "shared"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public setOldState(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->oldState:Ljava/lang/String;

    return-void
.end method

.method public setReadOnly()V
    .locals 1

    const/4 v0, 0x1

    .line 114
    iput-boolean v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->readOnly:Z

    return-void
.end method

.method public setState(Ljava/lang/String;)V
    .locals 2

    .line 119
    invoke-static {}, Lde/telekom/epub/utils/storage/StorageStateManager;->access$100()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  setState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StorageStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    .line 123
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->lastChangeTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Storage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " State: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unsetReadOnly()V
    .locals 1

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, p0, Lde/telekom/epub/utils/storage/StorageStateManager$Storage;->readOnly:Z

    return-void
.end method
