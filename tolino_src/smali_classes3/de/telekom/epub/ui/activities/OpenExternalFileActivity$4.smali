.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$4;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->showOpenFailedDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$4;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 961
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 962
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$4;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method
