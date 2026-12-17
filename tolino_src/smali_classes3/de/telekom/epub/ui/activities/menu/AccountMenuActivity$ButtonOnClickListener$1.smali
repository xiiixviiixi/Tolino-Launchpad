.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$1;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->resetSleepScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 361
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method
