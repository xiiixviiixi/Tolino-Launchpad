.class Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$8$1;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$8$1;)V
    .locals 0

    .line 1710
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1714
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    if-eqz v0, :cond_0

    .line 1715
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->hasNetworkConnection()V

    :cond_0
    return-void
.end method
