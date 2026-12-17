.class Lde/telekom/epub/ui/activities/BasicViewerActivity$8;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->showMarkAsFinishedDialogForReadingSample(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$homeButton:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V
    .locals 0

    .line 1992
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;->val$homeButton:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1995
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1996
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;->val$homeButton:Z

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    return-void
.end method
