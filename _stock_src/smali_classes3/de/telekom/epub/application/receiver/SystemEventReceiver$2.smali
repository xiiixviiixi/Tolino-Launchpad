.class Lde/telekom/epub/application/receiver/SystemEventReceiver$2;
.super Ljava/lang/Object;
.source "SystemEventReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/receiver/SystemEventReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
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

    .line 274
    iput-object p1, p0, Lde/telekom/epub/application/receiver/SystemEventReceiver$2;->this$0:Lde/telekom/epub/application/receiver/SystemEventReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 278
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 279
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    .line 281
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 282
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
