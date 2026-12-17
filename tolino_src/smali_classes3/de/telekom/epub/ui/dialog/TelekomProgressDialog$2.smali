.class Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;
.super Ljava/util/TimerTask;
.source "TelekomProgressDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/app/Activity;)V
    .locals 0

    .line 587
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 590
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->val$activity:Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;-><init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
