.class public final Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;
.super Ljava/lang/Object;
.source "NpsYesNoView.kt"

# interfaces
.implements Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "de/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2",
        "Lde/telekom/epub/ui/views/TelekomToggleButton$OnToggleListener;",
        "onToggle",
        "",
        "active",
        "",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .locals 2

    .line 35
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    sget v1, Lde/telekom/epub/R$id;->toggleYes:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomToggleButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomToggleButton;->resetActiveToggle()V

    .line 36
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    if-eqz p1, :cond_0

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->access$getNoVal$p(Lde/telekom/epub/ui/activities/menu/NpsYesNoView;)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getNO_CHOICE$ePub_V200_eInk_api19Release()I

    move-result p1

    :goto_0
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setNpsRatingVal$ePub_V200_eInk_api19Release(I)V

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getPrevRatingVal()I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getNO_CHOICE$ePub_V200_eInk_api19Release()I

    move-result v0

    if-ne p1, v0, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->isRatingValid()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 38
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->isRatingValid()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->onChoiceMade(ZZ)V

    .line 39
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/NpsYesNoView$initViews$2;->this$0:Lde/telekom/epub/ui/activities/menu/NpsYesNoView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->getNpsRatingVal()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/NpsYesNoView;->setPrevRatingVal$ePub_V200_eInk_api19Release(I)V

    return-void
.end method
