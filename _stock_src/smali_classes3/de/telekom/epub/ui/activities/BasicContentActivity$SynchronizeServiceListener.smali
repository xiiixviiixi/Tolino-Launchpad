.class Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SynchronizeServiceListener"
.end annotation


# instance fields
.field private manual:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Z)V
    .locals 0

    .line 113
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->manual:Z

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;)Z
    .locals 0

    .line 110
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->manual:Z

    return p0
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 120
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener$2;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
