.class Lde/telekom/epub/ui/activities/UpdateActivity$1$1;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity$1;->onPostExecute(Ljava/lang/Void;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity$1;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 247
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 248
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 249
    iget-object p2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->startActivity(Landroid/content/Intent;)V

    .line 250
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 251
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UpdateActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/UpdateActivity$1;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->finish()V

    :cond_0
    return-void
.end method
