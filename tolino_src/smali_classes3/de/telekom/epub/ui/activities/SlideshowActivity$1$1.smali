.class Lde/telekom/epub/ui/activities/SlideshowActivity$1$1;
.super Ljava/lang/Object;
.source "SlideshowActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SlideshowActivity$1;->onDemoError()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/SlideshowActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SlideshowActivity$1;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/SlideshowActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 71
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 72
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/SlideshowActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/SlideshowActivity$1;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/SlideshowActivity;->finish()V

    return-void
.end method
