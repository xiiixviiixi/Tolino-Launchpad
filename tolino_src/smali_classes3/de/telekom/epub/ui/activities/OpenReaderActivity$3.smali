.class Lde/telekom/epub/ui/activities/OpenReaderActivity$3;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V
    .locals 0

    .line 595
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 599
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 600
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$3;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method
