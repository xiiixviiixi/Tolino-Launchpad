.class Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$3;->onProgressChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->getTotalLength()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->getProgress()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateProgressDialog(JJ)V

    return-void
.end method
