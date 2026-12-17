.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$300(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
