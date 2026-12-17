.class Lde/telekom/epub/ui/views/MenuSlider$1;
.super Ljava/lang/Object;
.source "MenuSlider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/MenuSlider;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/MenuSlider;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/MenuSlider;)V
    .locals 0

    .line 472
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider$1;->this$0:Lde/telekom/epub/ui/views/MenuSlider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 476
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider$1;->this$0:Lde/telekom/epub/ui/views/MenuSlider;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSlider;->access$000(Lde/telekom/epub/ui/views/MenuSlider;)Landroid/view/View$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 477
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider$1;->this$0:Lde/telekom/epub/ui/views/MenuSlider;

    invoke-static {v0}, Lde/telekom/epub/ui/views/MenuSlider;->access$000(Lde/telekom/epub/ui/views/MenuSlider;)Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method
