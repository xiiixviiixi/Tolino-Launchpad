.class Lde/telekom/epub/ui/activities/BasicViewerActivity$13;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V
    .locals 0

    .line 2340
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2344
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2345
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 2346
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->val$id:I

    const p2, 0x300001

    if-ne p1, p2, :cond_0

    .line 2347
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeDocument()V

    goto :goto_0

    .line 2349
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deleteDocument()Z

    .line 2351
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
