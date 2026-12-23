.class final Lde/telekom/epub/ui/activities/AppsSimpleView$Click;
.super Ljava/lang/Object;
.source "AppsSimpleView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AppsSimpleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Click"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final intent:Landroid/content/Intent;

.field private final launcherPage:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;I)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->context:Landroid/content/Context;

    .line 63
    iput-object p2, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->intent:Landroid/content/Intent;

    .line 64
    iput p3, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->launcherPage:I

    .line 65
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 70
    :try_start_0
    iget p1, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->launcherPage:I

    if-ltz p1, :cond_10

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->context:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_f

    .line 72
    check-cast v0, Landroid/app/Activity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V

    .line 74
    :cond_f
    return-void

    .line 76
    :cond_10
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->context:Landroid/content/Context;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Click;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    .line 78
    goto :goto_19

    .line 77
    :catchall_18
    move-exception p1

    .line 79
    :goto_19
    return-void
.end method
