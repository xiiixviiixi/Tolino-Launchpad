.class Lde/telekom/epub/ui/controller/ControllerDogears$1;
.super Ljava/lang/Object;
.source "ControllerDogears.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/ControllerDogears;->addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

.field final synthetic val$basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$dogearLocationString:Ljava/lang/String;

.field final synthetic val$screenText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/ControllerDogears;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$dogearLocationString:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "undefined"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$000(Lde/telekom/epub/ui/controller/ControllerDogears;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$dogearLocationString:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$108(Lde/telekom/epub/ui/controller/ControllerDogears;)I

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$200(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 111
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$000(Lde/telekom/epub/ui/controller/ControllerDogears;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$dogearLocationString:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v3}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$100(Lde/telekom/epub/ui/controller/ControllerDogears;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->addDogearWithPosition(Ljava/lang/String;I)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 113
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 114
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v2}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$300(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/util/regex/Pattern;

    move-result-object v2

    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 115
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 116
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0xc8

    iget-object v6, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$screenText:Ljava/lang/String;

    .line 117
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 116
    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDogear;->setName(Ljava/lang/String;)V

    .line 120
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v2}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$400(Lde/telekom/epub/ui/controller/ControllerDogears;)Ljava/util/Set;

    move-result-object v2

    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$dogearLocationString:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 121
    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->addDogearToDatabase(Lde/telekom/epub/business/beans/BeanDogear;)J

    move-result-wide v4

    .line 122
    invoke-virtual {v1, v4, v5}, Lde/telekom/epub/business/beans/BeanDogear;->setPrimaryKey(J)V

    .line 123
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v4, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->val$basicViewerActivity:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2, v1, v4}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$500(Lde/telekom/epub/ui/controller/ControllerDogears;Lde/telekom/epub/business/beans/BeanDogear;Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/utils/Utils;->appendClippingTextToFile(Ljava/lang/String;)V

    .line 124
    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$600(Lde/telekom/epub/ui/controller/ControllerDogears;Lde/telekom/epub/business/beans/BeanDogear;)V

    .line 125
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerDogears$1;->this$0:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-static {v1, v3}, Lde/telekom/epub/ui/controller/ControllerDogears;->access$702(Lde/telekom/epub/ui/controller/ControllerDogears;Z)Z

    .line 127
    :cond_2
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_3
    :goto_0
    return-void
.end method
