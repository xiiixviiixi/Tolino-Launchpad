.class Lde/telekom/epub/ui/activities/BasicContentActivity$15;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 1547
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$15;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1551
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$15;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/high16 v0, 0x7000000

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->removeDialog(I)V

    return-void
.end method
