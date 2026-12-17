.class public Lde/telekom/epub/debug/fragments/OptionPage5;
.super Landroidx/fragment/app/Fragment;
.source "OptionPage5.java"


# instance fields
.field private otaGroupValue:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private init(Landroid/view/ViewGroup;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage5;->initOtaGroups(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private initOtaGroups(Landroid/view/ViewGroup;)V
    .locals 4

    const v0, 0x7f080204

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage5;->otaGroupValue:Landroid/widget/TextView;

    .line 44
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/debug/fragments/OptionPage5;->updateOtaGroup()V

    const v1, 0x7f080202

    .line 46
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$DLtEjajlIAPQ1FUOp7Z9TLculds;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$DLtEjajlIAPQ1FUOp7Z9TLculds;-><init>(Lde/telekom/epub/debug/fragments/OptionPage5;Lde/telekom/epub/application/ApplicationPreferencesManager;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getDebugSettingsLastOpenCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "d820afedd912b83340429595ad855b893815bb85661b2b50e0892f7b3d720e6c8ebad365623f8896ba946957c1ff70a3fcf51a2127041804fb17c46c671c37c0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0801ff

    .line 50
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 51
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$zeL7_SmCMboFmBT3qE7XZAi0hGo;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$zeL7_SmCMboFmBT3qE7XZAi0hGo;-><init>(Lde/telekom/epub/debug/fragments/OptionPage5;Lde/telekom/epub/application/ApplicationPreferencesManager;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    const v1, 0x7f080200

    .line 55
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$Kwp-tKaYatUnagtnScJvLAGLK_4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$Kwp-tKaYatUnagtnScJvLAGLK_4;-><init>(Lde/telekom/epub/debug/fragments/OptionPage5;Lde/telekom/epub/application/ApplicationPreferencesManager;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080201

    .line 58
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$egzguTljP-ZbvjhLa9CumlxXBkU;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/debug/fragments/-$$Lambda$OptionPage5$egzguTljP-ZbvjhLa9CumlxXBkU;-><init>(Lde/telekom/epub/debug/fragments/OptionPage5;Lde/telekom/epub/application/ApplicationPreferencesManager;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V
    .locals 0

    .line 38
    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/debug/fragments/OptionPage5;->updateOtaGroup()V

    return-void
.end method

.method private updateOtaGroup()V
    .locals 2

    .line 34
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage5;->otaGroupValue:Landroid/widget/TextView;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getOtaGroup()Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initOtaGroups$0$OptionPage5(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/view/View;)V
    .locals 0

    .line 47
    sget-object p2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->NONE:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage5;->setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    return-void
.end method

.method public synthetic lambda$initOtaGroups$1$OptionPage5(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/view/View;)V
    .locals 0

    .line 52
    sget-object p2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->ALPHA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage5;->setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    return-void
.end method

.method public synthetic lambda$initOtaGroups$2$OptionPage5(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/view/View;)V
    .locals 0

    .line 56
    sget-object p2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->BETA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage5;->setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    return-void
.end method

.method public synthetic lambda$initOtaGroups$3$OptionPage5(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/view/View;)V
    .locals 0

    .line 59
    sget-object p2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->GAMMA:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/debug/fragments/OptionPage5;->setOtaGroup(Lde/telekom/epub/application/ApplicationPreferencesManager;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0b005b

    const/4 v0, 0x0

    .line 24
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 25
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/fragments/OptionPage5;->init(Landroid/view/ViewGroup;)V

    return-object p1
.end method
