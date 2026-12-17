.class Lde/telekom/epub/ui/activities/BasicContentActivity$2;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->startDeletionDialogs(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$deliverables:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->val$deliverables:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 214
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    const/4 v0, 0x1

    const/16 v1, 0xb

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0xc

    if-ne p2, v1, :cond_1

    .line 218
    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    .line 219
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->areDeliverablesLocalOnly()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 225
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->val$deliverables:Ljava/util/List;

    invoke-static {p1, v0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$200(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V

    goto :goto_1

    .line 227
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$2;->val$deliverables:Ljava/util/List;

    invoke-static {p1, v0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$300(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V

    :goto_1
    return-void
.end method
