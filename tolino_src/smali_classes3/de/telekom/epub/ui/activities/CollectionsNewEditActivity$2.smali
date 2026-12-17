.class Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;
.super Ljava/util/TimerTask;
.source "CollectionsNewEditActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->openKeyboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 292
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
