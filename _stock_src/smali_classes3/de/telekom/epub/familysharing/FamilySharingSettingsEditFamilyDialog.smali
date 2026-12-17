.class public Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;
.super Landroid/app/Dialog;
.source "FamilySharingSettingsEditFamilyDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;
    }
.end annotation


# instance fields
.field private addMemberView:Landroid/view/View;

.field private final context:Landroid/content/Context;

.field private final listener:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

.field private memberListView:Landroid/widget/LinearLayout;

.field private ownerCharCircleText:Lde/telekom/epub/ui/views/TelekomTextView;

.field private ownerNameTextView:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 35
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v0, 0x7f0b009a

    .line 36
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->setContentView(I)V

    .line 37
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->listener:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

    .line 38
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->context:Landroid/content/Context;

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->initViews()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;
    .locals 0

    .line 15
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->listener:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->showConfirmDeleteMemberDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method

.method private initViews()V
    .locals 3

    const v0, 0x7f0802bb

    .line 43
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 44
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802bd

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 52
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802c1

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->ownerCharCircleText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0802c2

    .line 60
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->ownerNameTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0802bf

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 63
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802bc

    .line 70
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->memberListView:Landroid/widget/LinearLayout;

    .line 71
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->updateMemberListView()V

    .line 73
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b009d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->addMemberView:Landroid/view/View;

    .line 74
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$4;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0802ce

    .line 81
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 82
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$5;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->update()V

    return-void
.end method

.method private showConfirmDeleteMemberDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 7

    .line 123
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->context:Landroid/content/Context;

    const v2, 0x7f0f01a0

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0b0099

    .line 124
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    const v1, 0x7f0802c5

    .line 126
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 127
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802c6

    .line 134
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 135
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->context:Landroid/content/Context;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const v5, 0x7f0e0234

    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0802ba

    .line 137
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 138
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->context:Landroid/content/Context;

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v5, v4, v6

    const v5, 0x7f0e0231

    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0802b9

    .line 140
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 141
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->context:Landroid/content/Context;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object v4, v3, v6

    const v4, 0x7f0e0233

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0802ca

    .line 143
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 144
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$8;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$8;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802cb

    .line 150
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 151
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;

    invoke-direct {v2, p0, p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private updateAddMemberView()V
    .locals 2

    .line 163
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 164
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->memberListView:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->addMemberView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private updateMemberListView()V
    .locals 6

    .line 105
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->memberListView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 106
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 107
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0b009e

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 108
    new-instance v3, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0802b8

    .line 114
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 115
    iget-object v4, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0x7f0802c0

    .line 116
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 117
    iget-object v1, v1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->memberListView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private updateOwnerView()V
    .locals 3

    .line 99
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    .line 100
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->ownerCharCircleText:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->ownerNameTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public update()V
    .locals 0

    .line 93
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->updateOwnerView()V

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->updateMemberListView()V

    .line 95
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->updateAddMemberView()V

    return-void
.end method
