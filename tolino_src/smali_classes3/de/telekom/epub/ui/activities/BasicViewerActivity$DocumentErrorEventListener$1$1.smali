.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;)V
    .locals 0

    .line 375
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$1;->this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 379
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 380
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1$1;->this$2:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
