.class Lde/telekom/epub/ui/activities/AppsCardView$4;
.super Ljava/lang/Object;
.source "AppsCardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AppsCardView;->card(Landroid/content/Context;Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 338
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$4;->val$entry:Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 342
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$4;->val$entry:Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_d

    .line 343
    :catchall_c
    move-exception p1

    :goto_d
    nop

    .line 344
    return-void
.end method
