.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontNavigationOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;)V
    .locals 0

    .line 269
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    const v1, 0x7f080342

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewSwitcher;

    .line 274
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2300(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/widget/LinearLayout;

    move-result-object v1

    if-ne p1, v1, :cond_0

    .line 275
    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->showNext()V

    .line 276
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 277
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v1

    if-ne p1, v1, :cond_1

    .line 278
    invoke-virtual {v0}, Landroid/widget/ViewSwitcher;->showPrevious()V

    .line 279
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2200(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 280
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2400(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 281
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2510(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I

    .line 282
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    goto :goto_0

    .line 283
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2700(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 284
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2508(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)I

    .line 285
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontNavigationOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$2600(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)V

    :cond_3
    :goto_0
    return-void
.end method
