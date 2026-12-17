.class public final Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;
.super Landroid/app/Dialog;
.source "DialogNewFeatureAutoSync.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;",
        "Landroid/app/Dialog;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const p1, 0x7f0b007b

    .line 52
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->setContentView(I)V

    .line 53
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 58
    :goto_0
    sget p1, Lde/telekom/epub/R$id;->application_main_menu_slimtop_area_lable:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0e00d0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 60
    sget p1, Lde/telekom/epub/R$id;->application_main_menu_slimtop_button_back:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/shamanland/fonticon/FontIconView;

    new-instance v0, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogAutoSyncMoreInfo$WgUG8_nrRJ1x__mksSgcwdcz4d8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogAutoSyncMoreInfo$WgUG8_nrRJ1x__mksSgcwdcz4d8;-><init>(Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;)V

    invoke-virtual {p1, v0}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->dismiss()V

    return-void
.end method

.method public static synthetic lambda$WgUG8_nrRJ1x__mksSgcwdcz4d8(Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->_init_$lambda-0(Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;Landroid/view/View;)V

    return-void
.end method
