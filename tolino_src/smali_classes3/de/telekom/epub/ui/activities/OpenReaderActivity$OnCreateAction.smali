.class Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnCreateAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/ui/activities/OpenReaderActivity$1;)V
    .locals 0

    .line 256
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 6

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getLastReaderOpenAttempt()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    const-wide/16 v3, 0xbb8

    cmp-long v5, v0, v3

    if-gez v5, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "another book is already being opened, ignoring open request!"

    .line 262
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 265
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastReaderOpenAttempt(J)V

    .line 266
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f0b00f6

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->setContentView(I)V

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f08046b

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    const v1, 0x7f08046c

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$502(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/widget/RelativeLayout;)Landroid/widget/RelativeLayout;

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/CommandCallBean;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$002(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;

    .line 270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->access$600(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/content/Intent;)V

    return-void
.end method
