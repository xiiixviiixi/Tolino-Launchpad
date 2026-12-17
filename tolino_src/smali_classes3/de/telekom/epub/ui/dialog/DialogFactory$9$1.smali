.class Lde/telekom/epub/ui/dialog/DialogFactory$9$1;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory$9;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DialogFactory$9;

.field final synthetic val$baseActivity:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/DialogFactory$9;Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 742
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->this$0:Lde/telekom/epub/ui/dialog/DialogFactory$9;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->val$baseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 746
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->val$baseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 747
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->this$0:Lde/telekom/epub/ui/dialog/DialogFactory$9;

    iget-object v0, v0, Lde/telekom/epub/ui/dialog/DialogFactory$9;->val$context:Landroid/content/Context;

    instance-of v0, v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    if-eqz v0, :cond_0

    .line 748
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->this$0:Lde/telekom/epub/ui/dialog/DialogFactory$9;

    iget-object v0, v0, Lde/telekom/epub/ui/dialog/DialogFactory$9;->val$context:Landroid/content/Context;

    check-cast v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    goto :goto_0

    .line 750
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$9$1;->val$baseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->onContentChanged()V

    :goto_0
    return-void
.end method
