.class Lde/telekom/epub/ui/activities/BaseActivity$5$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$5;->showDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$5;)V
    .locals 0

    .line 1388
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1391
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/BaseActivity$5;->access$1002(Lde/telekom/epub/ui/activities/BaseActivity$5;Z)Z

    .line 1392
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1393
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity$5;->access$1100(Lde/telekom/epub/ui/activities/BaseActivity$5;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1394
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BaseActivity$5;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    goto :goto_0

    .line 1396
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$5;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BaseActivity$5;->access$1200(Lde/telekom/epub/ui/activities/BaseActivity$5;)V

    :goto_0
    return-void
.end method
