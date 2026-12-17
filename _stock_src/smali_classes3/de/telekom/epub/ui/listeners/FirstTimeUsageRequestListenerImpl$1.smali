.class Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestListenerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->onFtuFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

.field final synthetic val$throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;Ljava/lang/Throwable;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iput-object p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;->val$throwable:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$1;->val$throwable:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$000(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;Ljava/lang/Throwable;)V

    return-void
.end method
