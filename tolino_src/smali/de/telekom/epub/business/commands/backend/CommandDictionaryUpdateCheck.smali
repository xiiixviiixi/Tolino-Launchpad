.class public Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;
.super Ljava/lang/Object;
.source "CommandDictionaryUpdateCheck.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final dictionaryUpdateCheckListener:Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;

.field private final refreshDataFromBackend:Z

.field private final showFeedbackDialog:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 31
    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;-><init>(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->dictionaryUpdateCheckListener:Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;

    .line 38
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->refreshDataFromBackend:Z

    .line 39
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->showFeedbackDialog:Z

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 56
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->refreshDataFromBackend:Z

    if-eqz v0, :cond_0

    .line 57
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetDictionaryList;-><init>()V

    .line 58
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 60
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->getDictionaryInfos()Ljava/util/List;

    move-result-object v0

    .line 61
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 62
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 63
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 64
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 67
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->dictionaryUpdateCheckListener:Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;

    if-eqz v0, :cond_3

    .line 68
    iget-boolean v2, p0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;->showFeedbackDialog:Z

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;->updateCheckIsFinished(Ljava/util/List;Z)V

    :cond_3
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 78
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
