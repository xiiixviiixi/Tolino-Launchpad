.class Lde/telekom/epub/ui/activities/FilesHeader$4;
.super Ljava/lang/Object;
.source "FilesHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/FilesHeader;->scheduleApply(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$pill:Landroid/widget/TextView;

.field final synthetic val$wrap:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$wrap:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$pill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$wrap:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/FilesHeader$4;->val$pill:Landroid/widget/TextView;

    # invokes: Lde/telekom/epub/ui/activities/FilesHeader;->applyPillText(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesHeader;->access$400(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V

    .line 191
    return-void
.end method
