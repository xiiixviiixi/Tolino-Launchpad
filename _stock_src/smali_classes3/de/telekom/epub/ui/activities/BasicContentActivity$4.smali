.class Lde/telekom/epub/ui/activities/BasicContentActivity$4;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->showSecondDeletionConfirmationDialog(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$deleteFormWhichLocation:I

.field final synthetic val$deliverables:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V
    .locals 0

    .line 345
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->val$deliverables:Ljava/util/List;

    iput p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->val$deleteFormWhichLocation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 349
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 350
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->val$deliverables:Ljava/util/List;

    iget v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$4;->val$deleteFormWhichLocation:I

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->access$300(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V

    return-void
.end method
