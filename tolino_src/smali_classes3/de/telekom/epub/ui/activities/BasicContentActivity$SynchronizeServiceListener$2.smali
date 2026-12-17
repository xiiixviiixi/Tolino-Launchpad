.class Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 143
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/high16 v1, 0x7000000

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showDialog(I)V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->checkDictionaryUpdate(ZZ)V

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->access$100(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;)Z

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/business/AutoSyncManager;->triggerAutoSync(Z)V

    :cond_0
    return-void
.end method
