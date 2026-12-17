.class Lde/telekom/epub/application/receiver/SystemEventReceiver$1;
.super Ljava/util/TimerTask;
.source "SystemEventReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/receiver/SystemEventReceiver;->handleMediaRemovalEvents(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$1;->this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 158
    new-instance v0, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;

    iget-object v1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$1;->this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;

    invoke-direct {v0, v1}, Lde/telekom/epub/application/receiver/SystemEventReceiver$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Lde/telekom/epub/application/receiver/SystemEventReceiver;)V

    .line 159
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
