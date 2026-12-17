.class final Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "POSDemoReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 321
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 325
    invoke-static {}, Lde/telekom/epub/ui/activities/SlideshowActivity;->areThereSlidesToShow()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->isActive()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 326
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v0, Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 327
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
