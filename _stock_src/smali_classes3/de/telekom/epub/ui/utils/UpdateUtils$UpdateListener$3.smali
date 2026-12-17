.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->onUpdateResultFinished(Lde/telekom/epub/business/beans/BeanUpdateInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

.field final synthetic val$updateInfo:Lde/telekom/epub/business/beans/BeanUpdateInfo;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;Lde/telekom/epub/business/beans/BeanUpdateInfo;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->val$updateInfo:Lde/telekom/epub/business/beans/BeanUpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 263
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->val$updateInfo:Lde/telekom/epub/business/beans/BeanUpdateInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanUpdateInfo;->getUpdateIndicator()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    .line 266
    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$400(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 273
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$300(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$500(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)V

    goto :goto_1

    .line 267
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 268
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenDictionaryCheckTimestamp(J)V

    const/4 v1, 0x0

    .line 269
    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefDictionaryRefreshFromBackend(Z)V

    .line 270
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    :cond_2
    :goto_1
    return-void
.end method
