.class Lde/telekom/epub/business/commands/local/CommandAddEdataLocally$1;
.super Ljava/lang/Object;
.source "CommandAddEdataLocally.java"

# interfaces
.implements Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->readMetadata(Lde/telekom/epub/business/types/DocumentType;)Lde/telekom/epub/business/beans/BeanEpubMetadata;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;)V
    .locals 0

    .line 431
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally$1;->this$0:Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isForceClosingDocumentDialogAlreadyShown()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onErrorOccured(Ljava/lang/String;)V
    .locals 2

    const-string v0, "E_ADEPT_CORE_USER_NOT_ACTIVATED"

    .line 441
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally$1;->this$0:Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->access$002(Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;Z)Z

    .line 445
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
