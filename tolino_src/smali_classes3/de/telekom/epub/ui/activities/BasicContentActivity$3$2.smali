.class Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity$3;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity$3;Ljava/lang/Throwable;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;->this$1:Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$3$2;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
