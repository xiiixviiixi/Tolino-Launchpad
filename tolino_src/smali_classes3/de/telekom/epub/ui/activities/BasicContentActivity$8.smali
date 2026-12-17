.class Lde/telekom/epub/ui/activities/BasicContentActivity$8;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$adobeAccountAction:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/String;)V
    .locals 0

    .line 861
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->val$adobeAccountAction:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 865
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 866
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 867
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->val$adobeAccountAction:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 869
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget p2, p2, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    const/16 v0, 0xa

    if-ne p2, v0, :cond_0

    const/16 p2, 0xe

    goto :goto_0

    :cond_0
    const/16 p2, 0xb

    .line 874
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
