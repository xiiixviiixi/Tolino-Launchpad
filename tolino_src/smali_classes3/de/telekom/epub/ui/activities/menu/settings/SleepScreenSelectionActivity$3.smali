.class Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$3;
.super Ljava/lang/Object;
.source "SleepScreenSelectionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->showNoPicturesDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 104
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 105
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->finish()V

    return-void
.end method
