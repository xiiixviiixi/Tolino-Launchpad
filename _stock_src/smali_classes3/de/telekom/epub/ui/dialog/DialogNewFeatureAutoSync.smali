.class public final Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;
.super Landroid/app/Dialog;
.source "DialogNewFeatureAutoSync.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0002\u00a8\u0006\u0007"
    }
    d2 = {
        "Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;",
        "Landroid/app/Dialog;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "getSelectedLevel",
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


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0f0114

    .line 11
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v0, 0x7f0b0089

    .line 14
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->setContentView(I)V

    .line 15
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 20
    :goto_0
    sget v0, Lde/telekom/epub/R$id;->btnOk:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogNewFeatureAutoSync$WjSsRPHAISW9y_wCE_CrGfCgN40;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogNewFeatureAutoSync$WjSsRPHAISW9y_wCE_CrGfCgN40;-><init>(Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    sget v0, Lde/telekom/epub/R$id;->btnMoreInfo:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogNewFeatureAutoSync$t7UdQFCi7hIRZMn13gxyht4UFt0;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/dialog/-$$Lambda$DialogNewFeatureAutoSync$t7UdQFCi7hIRZMn13gxyht4UFt0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;Landroid/view/View;)V
    .locals 1

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->getSelectedLevel()I

    move-result p1

    .line 22
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 23
    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setCloudSyncState(I)V

    .line 24
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefNewFeatureAutoSyncDialogShown()V

    .line 25
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->dismiss()V

    return-void
.end method

.method private static final _init_$lambda-1(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    const-string p1, "$context"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance p1, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DialogAutoSyncMoreInfo;->show()V

    return-void
.end method

.method private final getSelectedLevel()I
    .locals 2

    .line 37
    sget v0, Lde/telekom/epub/R$id;->radioGroup:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v0

    .line 38
    sget v1, Lde/telekom/epub/R$id;->optLevel1:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getId()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 39
    :cond_0
    sget v1, Lde/telekom/epub/R$id;->optLevel2:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getId()I

    move-result v1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    .line 40
    :cond_1
    sget v1, Lde/telekom/epub/R$id;->optLevel3:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getId()I

    move-result v1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    .line 41
    :cond_2
    sget v1, Lde/telekom/epub/R$id;->optLevel4:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->getId()I

    move-result v1

    if-ne v0, v1, :cond_3

    const/4 v0, 0x3

    :goto_0
    return v0

    .line 43
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "invalid level"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic lambda$WjSsRPHAISW9y_wCE_CrGfCgN40(Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->_init_$lambda-0(Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$t7UdQFCi7hIRZMn13gxyht4UFt0(Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/DialogNewFeatureAutoSync;->_init_$lambda-1(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
