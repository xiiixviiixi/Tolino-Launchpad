.class Lde/telekom/epub/ui/activities/FilesHeader$3;
.super Ljava/lang/Object;
.source "FilesHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/FilesHeader;->installLayout(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$clock:Landroid/view/View;

.field final synthetic val$header:Landroid/view/View;

.field final synthetic val$icons:Landroid/view/View;

.field final synthetic val$pill:Landroid/widget/TextView;

.field final synthetic val$wrap:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$header:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$clock:Landroid/view/View;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$icons:Landroid/view/View;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$wrap:Landroid/view/View;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$pill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$header:Landroid/view/View;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$clock:Landroid/view/View;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$icons:Landroid/view/View;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$wrap:Landroid/view/View;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/FilesHeader$3;->val$pill:Landroid/widget/TextView;

    # invokes: Lde/telekom/epub/ui/activities/FilesHeader;->position(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/ui/activities/FilesHeader;->access$300(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V

    .line 159
    return-void
.end method
