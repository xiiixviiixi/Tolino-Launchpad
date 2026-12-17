.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandApplicationUpdateCheck$OnUpdateResultListener;
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/UpdateUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UpdateListener"
.end annotation


# instance fields
.field private final activity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private final isActivelySearched:Z

.field private final isRunningInBackground:Z


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZ)V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 164
    iput-boolean p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->isRunningInBackground:Z

    .line 165
    iput-boolean p3, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->isActivelySearched:Z

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZLde/telekom/epub/ui/utils/UpdateUtils$1;)V
    .locals 0

    .line 155
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZ)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 0

    .line 155
    iget-object p0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Z
    .locals 0

    .line 155
    iget-boolean p0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->isRunningInBackground:Z

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Z
    .locals 0

    .line 155
    iget-boolean p0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->isActivelySearched:Z

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)V
    .locals 0

    .line 155
    invoke-direct {p0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->checkDictionaryUpdate()V

    return-void
.end method

.method private checkDictionaryUpdate()V
    .locals 3

    .line 170
    new-instance v0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/business/DataFacade;->updateDictionariesCheck(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 233
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 0

    return-void
.end method

.method public onUpdateResultFinished(Lde/telekom/epub/business/beans/BeanUpdateInfo;)V
    .locals 2

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;Lde/telekom/epub/business/beans/BeanUpdateInfo;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
