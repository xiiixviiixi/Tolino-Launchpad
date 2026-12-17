.class Lde/telekom/epub/ui/activities/LoginActivity$2$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$2;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 674
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$2;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/LoginActivity$2;->val$fail:Ljava/lang/Throwable;

    instance-of p2, p2, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz p2, :cond_0

    .line 675
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$2;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1600(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    .line 677
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 678
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/LoginActivity$2;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    return-void
.end method
