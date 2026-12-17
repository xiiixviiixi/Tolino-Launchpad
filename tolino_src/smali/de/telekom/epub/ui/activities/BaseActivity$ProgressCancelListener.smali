.class Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProgressCancelListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 281
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 285
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 286
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "onCancel(): cancel progress dialog"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 289
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onProgressDialogCancel()V

    .line 290
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->access$100(Lde/telekom/epub/ui/activities/BaseActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 291
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    :cond_1
    return-void
.end method
