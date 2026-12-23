.class Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeliverableClickListener"
.end annotation


# instance fields
.field private final beanDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->beanDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadingStats;->beginSession(Landroid/content/Context;)V

    .line 229
    invoke-static {}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1200()Ljava/lang/String;

    move-result-object p1

    const-string v0, "klicked on an eBook on the Homescreen"

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->beanDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 231
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->beanDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, p1

    const-string p1, "startReader - book: %s, path: %s"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 232
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->beanDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    :try_start_0
    invoke-virtual {p1, v2, v3, v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->startReader(JLandroid/app/Activity;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "TOLINO_CRASH"
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    :cond_0
    return-void
.end method
