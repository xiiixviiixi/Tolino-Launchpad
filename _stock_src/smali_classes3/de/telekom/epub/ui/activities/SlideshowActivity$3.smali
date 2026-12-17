.class Lde/telekom/epub/ui/activities/SlideshowActivity$3;
.super Ljava/lang/Object;
.source "SlideshowActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SlideshowActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$3;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 92
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$3;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$3;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SlideshowActivity;->startActivity(Landroid/content/Intent;)V

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$3;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/SlideshowActivity;->finish()V

    return-void
.end method
