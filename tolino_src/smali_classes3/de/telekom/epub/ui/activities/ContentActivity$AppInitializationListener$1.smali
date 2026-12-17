.class Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->hideProgressDialog()V

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    instance-of v0, v0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$402(Lde/telekom/epub/ui/activities/ContentActivity;Z)Z

    .line 229
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
