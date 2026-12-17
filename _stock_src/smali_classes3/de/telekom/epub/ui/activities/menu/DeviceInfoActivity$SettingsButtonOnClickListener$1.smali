.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->openManual()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

.field final synthetic val$contentPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;Ljava/lang/String;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->val$contentPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 1

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hideProgressDialog()V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 164
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hideProgressDialog()V

    .line 165
    sget-object p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Handle languageContent failed when tried to open manual from menu."

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 2

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hideProgressDialog()V

    .line 149
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 150
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->val$contentPath:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 152
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    goto :goto_0

    .line 155
    :cond_0
    sget-object p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Couldn\'t access manual deliverable after language content is handled."

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 144
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method
