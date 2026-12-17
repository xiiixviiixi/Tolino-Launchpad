.class Lde/telekom/epub/ui/activities/BaseActivity$9$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$9;)V
    .locals 0

    .line 1832
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 1836
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BaseActivity$9$1$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$9$1;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 1855
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$9$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$9;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$9;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$9$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BaseActivity$9$1$2;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$9$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
