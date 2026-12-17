.class final Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ActivityBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 149
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 153
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "de.telekom.epub.intent.BROADCAST_ACTION_DATA_CHANGE"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 154
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onDataChanged()V

    :cond_0
    return-void
.end method
