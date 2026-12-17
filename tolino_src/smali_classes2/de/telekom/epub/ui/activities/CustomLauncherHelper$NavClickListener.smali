.class public final Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;
.super Ljava/lang/Object;
.source "CustomLauncherHelper.java"
.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;
.field private final page:I

.method constructor <init>(Landroid/app/Activity;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->activity:Landroid/app/Activity;
    iput p2, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->page:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    const v0, -0xff0100
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->activity:Landroid/app/Activity;
    iget v1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->page:I

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->activity:Landroid/app/Activity;
    iget v1, p0, Lde/telekom/epub/ui/activities/CustomLauncherHelper$NavClickListener;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V
    return-void
.end method
