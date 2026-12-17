.class Lde/telekom/epub/ui/dialog/DialogFactory$5$1;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/DialogFactory$5;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DialogFactory$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/DialogFactory$5;)V
    .locals 0

    .line 594
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5$1;->this$0:Lde/telekom/epub/ui/dialog/DialogFactory$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 598
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DialogFactory$5$1;->this$0:Lde/telekom/epub/ui/dialog/DialogFactory$5;

    iget-object v0, v0, Lde/telekom/epub/ui/dialog/DialogFactory$5;->val$activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    return-void
.end method
