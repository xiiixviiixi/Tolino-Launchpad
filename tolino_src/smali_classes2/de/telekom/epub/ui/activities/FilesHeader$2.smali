.class Lde/telekom/epub/ui/activities/FilesHeader$2;
.super Ljava/lang/Object;
.source "FilesHeader.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

    .line 147
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$header:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$clock:Landroid/view/View;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$icons:Landroid/view/View;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$wrap:Landroid/view/View;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$pill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 151
    iget-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$header:Landroid/view/View;

    iget-object p3, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$clock:Landroid/view/View;

    iget-object p4, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$icons:Landroid/view/View;

    iget-object p5, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$wrap:Landroid/view/View;

    iget-object p6, p0, Lde/telekom/epub/ui/activities/FilesHeader$2;->val$pill:Landroid/widget/TextView;

    # invokes: Lde/telekom/epub/ui/activities/FilesHeader;->position(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    invoke-static/range {p1 .. p6}, Lde/telekom/epub/ui/activities/FilesHeader;->access$300(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V

    .line 152
    return-void
.end method
