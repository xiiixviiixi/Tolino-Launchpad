.class Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;
.super Ljava/lang/Object;
.source "DoubleCheckBoxView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;-><init>(Landroid/content/Context;ILandroid/widget/CompoundButton$OnCheckedChangeListener;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;Landroid/content/Context;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;->this$0:Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;

    iput-object p2, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 40
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView$1;->val$context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
