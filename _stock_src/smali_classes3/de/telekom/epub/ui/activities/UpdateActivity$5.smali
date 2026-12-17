.class Lde/telekom/epub/ui/activities/UpdateActivity$5;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;->initControlls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 518
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$5;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 522
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$5;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$700(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    .line 523
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$5;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$800(Lde/telekom/epub/ui/activities/UpdateActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 524
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$5;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$900(Lde/telekom/epub/ui/activities/UpdateActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 526
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$5;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->access$1000(Lde/telekom/epub/ui/activities/UpdateActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
