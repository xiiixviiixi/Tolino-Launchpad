.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method

.method private getManualContentPath()Ljava/lang/String;
    .locals 3

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Books"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Preinstalled"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 181
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getManualName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".epub"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private openManual()V
    .locals 4

    .line 130
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->getManualContentPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 133
    sget-object v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Content path of manual already exists, select belonging deliverable"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    goto :goto_0

    .line 136
    :cond_0
    sget-object v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "manual not exists on file system"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 139
    sget-object v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "direct match open manual"

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(JLandroid/content/Context;)V

    goto :goto_1

    .line 142
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->showProgressDialog(ZZ)V

    .line 143
    sget-object v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "reimport of manual necessary"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;Ljava/lang/String;)V

    invoke-static {v3, v1, v2}, Lde/telekom/epub/business/ContentFacade;->initLanguageContent(ZLjava/util/Locale;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    :goto_1
    return-void
.end method

.method private startActivity(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 120
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 121
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 102
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->finish()V

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$200(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 104
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x3

    const-string v1, "guided.tour.activity.intent.extra.user.clicked.back"

    .line 105
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v0, 0x1

    const-string v1, "guided.tour.activity.started.guided.tour.from.menu"

    .line 107
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 109
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$300(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 110
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->openManual()V

    goto :goto_0

    .line 111
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$400(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 112
    const-class p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    goto :goto_0

    .line 113
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$500(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 114
    const-class p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;->startActivity(Ljava/lang/Class;)V

    :cond_4
    :goto_0
    return-void
.end method
