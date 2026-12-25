.class Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;
.super Landroid/os/AsyncTask;
.source "HomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppAreaAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private deliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 126
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method

.method private initLibraryEmptyViews()V
    .locals 4

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$300(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const v1, 0x7f080360

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 159
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 160
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasFinishedReadingItems()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 162
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const v3, 0x7f0e0137

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    if-eqz v2, :cond_0

    .line 164
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const v3, 0x7f0e013d

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 166
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const v3, 0x7f0e0139

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 169
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-boolean v2, v2, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    if-eqz v2, :cond_2

    .line 170
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const v3, 0x7f0e013c

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 172
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const v3, 0x7f0e013f

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupHomeEmpty(Landroid/app/Activity;)V

    return-void
.end method

.method private setContentAreaVisibility(Z)V
    .locals 4

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$100(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 153
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$200(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    if-eqz p1, :cond_1

    const/16 v3, 0x8

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$300(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    if-eqz p1, :cond_2

    const/4 v1, 0x0

    :cond_2
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 126
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 133
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 134
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/HomeActivity;->currentShowFinishedReadings:Z

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/business/DataFacade;->getHomeScreenDeliverables(ZZ)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->filterLibraryDeliverables(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->filterHomeDeliverables(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->deliverables:Ljava/util/List;

    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 126
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 141
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 142
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->deliverables:Ljava/util/List;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 143
    :goto_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->setContentAreaVisibility(Z)V

    if-eqz p1, :cond_2

    # Empty list: refresh the custom Home layout host too, so a mode switch shows the empty state.
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->deliverables:Ljava/util/List;
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/HomeLayouts;->onBooks(Landroid/app/Activity;Ljava/util/List;)Z

    .line 145
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->initLibraryEmptyViews()V

    goto :goto_2

    .line 147
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->deliverables:Ljava/util/List;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$000(Lde/telekom/epub/ui/activities/HomeActivity;Ljava/util/List;)V

    :goto_2
    return-void
.end method
