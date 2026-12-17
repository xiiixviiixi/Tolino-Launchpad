.class Lde/telekom/epub/ui/activities/OpenReaderActivity$9;
.super Ljava/lang/Object;
.source "OpenReaderActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenReaderActivity;->showEpub3WarningDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V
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

    .line 1077
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$9;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1081
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1082
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity$9;->this$0:Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method
