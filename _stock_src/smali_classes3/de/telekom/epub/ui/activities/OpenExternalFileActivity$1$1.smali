.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1$1;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;)V
    .locals 0

    .line 582
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 586
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 587
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$1;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method
