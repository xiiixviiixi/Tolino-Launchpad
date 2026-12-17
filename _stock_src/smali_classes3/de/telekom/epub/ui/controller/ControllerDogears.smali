.class public Lde/telekom/epub/ui/controller/ControllerDogears;
.super Ljava/lang/Object;
.source "ControllerDogears.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_DOGEAR_TEXT_LENGTH:I = 0xc8


# instance fields
.field private cacheDirty:Z

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private dogearIndexCounter:I

.field private final dogearNameSchema:Ljava/util/regex/Pattern;

.field private dogearPagePositions:[D

.field private dogears:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final monitorDogears:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 61
    const-class v0, Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 62
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    .line 68
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->mListeners:Ljava/util/ArrayList;

    .line 73
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    const/4 v1, 0x1

    .line 74
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 76
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    const-string v0, "[A-Za-z0-9]+"

    .line 77
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearNameSchema:Ljava/util/regex/Pattern;

    if-eqz p1, :cond_0

    .line 89
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerDogears;->copyDogears()V

    return-void

    .line 87
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "deliverable or document was null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/controller/ControllerDogears;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 37
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/controller/ControllerDogears;)I
    .locals 0

    .line 37
    iget p0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearIndexCounter:I

    return p0
.end method

.method static synthetic access$108(Lde/telekom/epub/ui/controller/ControllerDogears;)I
    .locals 2

    .line 37
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearIndexCounter:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearIndexCounter:I

    return v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/lang/Object;
    .locals 0

    .line 37
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/util/regex/Pattern;
    .locals 0

    .line 37
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearNameSchema:Ljava/util/regex/Pattern;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/util/Set;
    .locals 0

    .line 37
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/controller/ControllerDogears;Lde/telekom/epub/business/beans/BeanDogear;Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->createDogearClippingText(Lde/telekom/epub/business/beans/BeanDogear;Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/controller/ControllerDogears;Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->notifyListenersForAdd(Lde/telekom/epub/business/beans/BeanDogear;)V

    return-void
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/controller/ControllerDogears;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    return p1
.end method

.method private buildLocationCache()V
    .locals 10

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [D

    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    .line 148
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 149
    invoke-static {v4}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v5

    .line 152
    iget-object v6, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v6, :cond_1

    .line 153
    iget-object v6, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v6, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 155
    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v6

    goto :goto_1

    :cond_1
    const/4 v6, 0x1

    :goto_1
    if-eqz v5, :cond_2

    if-nez v6, :cond_2

    .line 162
    invoke-interface {v5}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    goto :goto_2

    :cond_2
    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    .line 166
    sget-object v7, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Dogear with an invalid location found, locationString: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    move-wide v4, v5

    .line 169
    :goto_2
    iget-object v6, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    aput-wide v4, v6, v3

    add-int/lit8 v3, v3, 0x1

    .line 171
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 172
    sget-object v6, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "added dogearPos to cache: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 175
    :cond_3
    iput-boolean v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 176
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    invoke-static {v0}, Ljava/util/Arrays;->sort([D)V

    return-void

    :catchall_0
    move-exception v1

    .line 176
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    throw v1

    :goto_4
    goto :goto_3
.end method

.method private copyDogears()V
    .locals 4

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 207
    :try_start_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 208
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 210
    new-instance v2, Ljava/util/HashSet;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    iput-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    .line 211
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDogear;

    .line 212
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 215
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    .line 217
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method private createDogearClippingText(Lde/telekom/epub/business/beans/BeanDogear;Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x1

    .line 222
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v1, "\n"

    if-eqz v0, :cond_2

    .line 225
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 226
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 228
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 230
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 231
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, " ("

    .line 232
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 234
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 236
    :cond_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    :goto_0
    const v2, 0x7f0e00e3

    .line 238
    invoke-virtual {p2, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 239
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getDocumentPosition()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v2

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v6, v2, v4

    if-eqz v6, :cond_3

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double/2addr v2, v4

    const v4, 0x7f0e00e6

    .line 242
    invoke-virtual {p2, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    double-to-int v2, v2

    .line 243
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 245
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 246
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "\""

    .line 247
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 248
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 249
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 251
    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const p1, 0x7f0e00e1

    .line 252
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const p1, 0x7f0e00ad

    .line 254
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 253
    invoke-static {p1, v1, v2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuffer;

    const-string p1, "\n\n-----------------------------------\n"

    .line 255
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 256
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private notifyListenersForAdd(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 2

    const/4 v0, 0x1

    .line 702
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 703
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;

    .line 704
    invoke-interface {v1, p1}, Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;->onDogearAdded(Lde/telekom/epub/business/beans/BeanDogear;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyListenersForRemove(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 2

    const/4 v0, 0x1

    .line 710
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 711
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;

    .line 712
    invoke-interface {v1, p1}, Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;->onDogearRemoved(Lde/telekom/epub/business/beans/BeanDogear;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 2

    .line 101
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/controller/ControllerDogears$1;

    invoke-direct {v1, p0, p2, p1, p3}, Lde/telekom/epub/ui/controller/ControllerDogears$1;-><init>(Lde/telekom/epub/ui/controller/ControllerDogears;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 130
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public addEventListener(Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public changeDogearName(Lde/telekom/epub/business/beans/BeanDogear;Ljava/lang/String;)Z
    .locals 5

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    if-nez v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v2, 0x1

    .line 192
    :try_start_0
    iput-boolean v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 193
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 195
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDogear;->setName(Ljava/lang/String;)V

    .line 196
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->updateDogear(Lde/telekom/epub/business/beans/BeanDogear;)I

    .line 197
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDogear;

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDogear;->setName(Ljava/lang/String;)V

    .line 198
    monitor-exit v0

    return v2

    .line 200
    :cond_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    return v1
.end method

.method public deleteAllDogearsBetween(II)V
    .locals 6

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 262
    :try_start_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 263
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    if-eqz v2, :cond_2

    .line 265
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 266
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 267
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-lt v5, p1, :cond_0

    if-ge v5, p2, :cond_0

    .line 270
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 274
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 275
    invoke-virtual {p0, p2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->deleteDogear(Ljava/lang/String;Z)V

    goto :goto_1

    .line 278
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public deleteDogear(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 3

    .line 360
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 362
    :try_start_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 363
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->removeDogear(Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 364
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 366
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object p1

    .line 367
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lde/telekom/epub/business/DataFacade;->deleteDogearsFromDb(Ljava/lang/String;J)V

    .line 368
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public deleteDogear(Lde/telekom/epub/dom/interfaces/Location;)V
    .locals 1

    const/4 v0, 0x1

    .line 380
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    if-eqz p1, :cond_0

    .line 382
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 383
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->deleteDogear(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public deleteDogear(Ljava/lang/String;Z)V
    .locals 3

    .line 421
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 423
    :try_start_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 425
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lde/telekom/epub/business/DataFacade;->deleteDogearsFromDb(Ljava/lang/String;J)V

    .line 426
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz p2, :cond_0

    .line 429
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 432
    iget-object p2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->removeDogear(Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 433
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->notifyListenersForRemove(Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 436
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public existsDogearBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/business/beans/BeanDogear;
    .locals 16

    move-object/from16 v1, p0

    .line 522
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 523
    sget-object v0, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startLoc : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Lde/telekom/epub/dom/interfaces/Location;->toStringVerbose()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    sget-object v0, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endLoc   : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Lde/telekom/epub/dom/interfaces/Location;->toStringVerbose()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    :cond_0
    invoke-interface/range {p1 .. p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    const-wide v4, 0x40c3880000000000L    # 10000.0

    mul-double v2, v2, v4

    .line 527
    invoke-interface/range {p2 .. p2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v6

    mul-double v6, v6, v4

    .line 529
    iget-object v8, v1, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v8

    .line 530
    :try_start_0
    iget-object v0, v1, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v0, :cond_7

    iget-object v0, v1, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 532
    iget-object v0, v1, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v11, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 533
    invoke-static {v12}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 535
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 536
    sget-object v11, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "dogearLoc: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v13}, Lde/telekom/epub/dom/interfaces/Location;->toStringVerbose()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v11, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    :cond_1
    invoke-interface {v13}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v14

    mul-double v14, v14, v4

    cmpg-double v11, v2, v14

    if-gtz v11, :cond_2

    cmpg-double v11, v14, v6

    if-gtz v11, :cond_2

    const/4 v11, 0x1

    goto :goto_1

    :cond_2
    const/4 v11, 0x0

    .line 541
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v14

    if-eqz v14, :cond_3

    .line 542
    sget-object v14, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "found    : "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    if-eqz v13, :cond_4

    .line 546
    invoke-interface {v13}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_4
    if-eqz v11, :cond_5

    .line 550
    iget-object v0, v1, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v12}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v0

    goto :goto_2

    :cond_5
    const-wide v4, 0x40c3880000000000L    # 10000.0

    goto :goto_0

    :cond_6
    move-object v0, v9

    :goto_2
    move v10, v11

    goto :goto_3

    :cond_7
    move-object v0, v9

    .line 555
    :goto_3
    monitor-exit v8

    if-eqz v10, :cond_8

    if-eqz v0, :cond_8

    return-object v0

    :cond_8
    return-object v9

    :catchall_0
    move-exception v0

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method public existsDogearBetween(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;
    .locals 9

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 581
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_8

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 583
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 585
    invoke-static {p1, v5, v3}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v6

    .line 586
    invoke-virtual {v6}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1

    .line 589
    sget-object v5, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    const-string v6, "dogearBookmark is null"

    invoke-static {v5, v6}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v7, "\""

    .line 592
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 593
    array-length v7, v6

    const/16 v8, 0xf

    if-ge v7, v8, :cond_2

    .line 594
    monitor-exit v0

    return-object v3

    :cond_2
    const/4 v7, 0x3

    .line 596
    aget-object v7, v6, v7

    const/16 v8, 0xd

    .line 599
    aget-object v6, v6, v8

    if-eqz v6, :cond_6

    .line 602
    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    if-eqz v7, :cond_6

    .line 606
    invoke-static {p3, v7}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 607
    invoke-static {v7, p4}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    if-eq v4, v7, :cond_3

    if-nez v4, :cond_4

    :cond_3
    if-eq v6, v7, :cond_5

    if-nez v6, :cond_4

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :cond_5
    :goto_1
    move v4, v7

    :cond_6
    if-eqz v4, :cond_0

    .line 615
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object p1

    goto :goto_2

    :cond_7
    move-object p1, v3

    :goto_2
    move v2, v4

    goto :goto_3

    :cond_8
    move-object p1, v3

    .line 620
    :goto_3
    monitor-exit v0

    if-eqz v2, :cond_9

    if-eqz p1, :cond_9

    return-object p1

    :cond_9
    return-object v3

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method public existsDogearBetween(DD)Z
    .locals 6

    .line 454
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 455
    sget-object v0, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "searching dogear between "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " ... "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    if-eqz v0, :cond_1

    .line 458
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerDogears;->buildLocationCache()V

    .line 461
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 463
    :goto_0
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    array-length v3, v3

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    aget-wide v4, v3, v2

    cmpg-double v3, v4, p1

    if-gez v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 466
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    array-length p1, p1

    if-ge v2, p1, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogearPagePositions:[D

    aget-wide v2, p1, v2

    cmpg-double p1, v2, p3

    if-gez p1, :cond_4

    .line 467
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 468
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    const-string p2, "dogear found!"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    :cond_3
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    .line 473
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 474
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    const-string p2, "no dogear found!"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    :cond_5
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p1

    .line 477
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public existsDogearBetween(II)Z
    .locals 7

    .line 490
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 493
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 494
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-lt v3, p1, :cond_1

    if-ge v3, p2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 496
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 497
    sget-object v4, Lde/telekom/epub/ui/controller/ControllerDogears;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "found    : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    if-eqz v3, :cond_0

    :cond_3
    move v2, v3

    .line 504
    :cond_4
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z
    .locals 4

    if-eqz p1, :cond_0

    .line 641
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 642
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 644
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(DD)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public existsDogearOnCurrentPage(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    .line 661
    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 674
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getAllDogearsBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 291
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    if-eqz v1, :cond_3

    .line 293
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 294
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 295
    invoke-static {v3}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 297
    invoke-static {p1, p2, v4}, Lde/telekom/epub/dom/rmsdk/util/LocationHelper;->isLocationBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 299
    iget-object v5, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v5, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAllDogearsByPosition(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 300
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/beans/BeanDogear;

    .line 301
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 304
    :cond_1
    invoke-interface {v4}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    goto :goto_0

    .line 307
    :cond_2
    monitor-exit v0

    return-object v1

    :cond_3
    const/4 p1, 0x0

    .line 309
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 310
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public getAllDogearsBetween(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/readium/sdk/android/Package;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 320
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 321
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 323
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 324
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->dogears:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 325
    invoke-static {p1, v4, v2}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v5

    .line 326
    invoke-virtual {v5}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\""

    .line 328
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 329
    array-length v6, v5

    const/16 v7, 0xf

    if-ge v6, v7, :cond_1

    .line 330
    monitor-exit v0

    return-object v2

    :cond_1
    const/4 v6, 0x3

    .line 332
    aget-object v6, v5, v6

    const/16 v7, 0xd

    .line 333
    aget-object v5, v5, v7

    .line 334
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    if-eqz v6, :cond_0

    .line 336
    invoke-static {p3, v6}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 337
    invoke-static {v6, p4}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x1

    if-eq v5, v7, :cond_2

    if-nez v5, :cond_0

    :cond_2
    if-eq v6, v7, :cond_3

    if-nez v6, :cond_0

    .line 339
    :cond_3
    iget-object v5, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v5, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAllDogearsByPosition(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 340
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/beans/BeanDogear;

    .line 341
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 347
    :cond_4
    monitor-exit v0

    return-object v1

    .line 349
    :cond_5
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p1

    .line 350
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public getDogears()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDogear;",
            ">;"
        }
    .end annotation

    .line 685
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    .line 686
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 687
    monitor-exit v0

    return-object v1

    .line 689
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 690
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanDogear;

    .line 691
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v4

    if-nez v4, :cond_1

    .line 692
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 696
    :cond_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 697
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public removeEventListener(Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;)V
    .locals 1

    .line 723
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public updateDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 736
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 737
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerDogears;->copyDogears()V

    return-void

    .line 734
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "deliverable or document was null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public updateIsDeleted(Lde/telekom/epub/business/beans/BeanDogear;Z)V
    .locals 5

    .line 391
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->monitorDogears:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 392
    :try_start_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears;->cacheDirty:Z

    .line 393
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDogear;->setDeleted(Z)V

    .line 394
    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanDogear;->setDirty(Z)V

    .line 395
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v3

    add-long/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/business/beans/BeanDogear;->setModified(J)V

    .line 398
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getRevision()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 400
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->deleteDogear(Lde/telekom/epub/business/beans/BeanDogear;)V

    goto :goto_0

    .line 402
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->updateDogear(Lde/telekom/epub/business/beans/BeanDogear;)I

    :goto_0
    if-eqz p2, :cond_1

    .line 407
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->notifyListenersForRemove(Lde/telekom/epub/business/beans/BeanDogear;)V

    goto :goto_1

    .line 409
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->notifyListenersForAdd(Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 411
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
