.class Lde/telekom/epub/ui/activities/BaseActivity$1$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$1;->updateCheckIsFinished(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BaseActivity$1;

.field final synthetic val$dictionariesToUpdate:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$1;Ljava/util/List;)V
    .locals 0

    .line 549
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$1;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$1$1;->val$dictionariesToUpdate:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 553
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BaseActivity$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$1$1;->val$dictionariesToUpdate:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    .line 555
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
