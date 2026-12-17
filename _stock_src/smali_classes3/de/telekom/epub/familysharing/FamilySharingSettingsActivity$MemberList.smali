.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MemberList"
.end annotation


# instance fields
.field private addMemberView:Landroid/view/View;

.field private familyMembers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field

.field private memberlistView1:Landroid/widget/LinearLayout;

.field private memberlistView2:Landroid/widget/LinearLayout;

.field private owner:Lde/telekom/epub/business/models/familysharing/MemberData;

.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 318
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->familyMembers:Ljava/util/List;

    .line 319
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->initViews()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;)V
    .locals 0

    .line 308
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->update()V

    return-void
.end method

.method private addView(Landroid/view/View;)V
    .locals 2

    .line 342
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView1:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 343
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView1:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 345
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView2:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    :goto_0
    return-void
.end method

.method private getMemberListItem(Lde/telekom/epub/business/models/familysharing/MemberData;I)Landroid/view/View;
    .locals 4

    .line 378
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const v0, 0x7f0802b8

    .line 379
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 380
    iget-object v2, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    .line 381
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v0, 0x7f0802c0

    .line 382
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 383
    iget-object v1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 385
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method private initViews()V
    .locals 3

    .line 323
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v1, 0x7f0802d0

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView1:Landroid/widget/LinearLayout;

    .line 324
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v1, 0x7f0802d1

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView2:Landroid/widget/LinearLayout;

    .line 326
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b009c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addMemberView:Landroid/view/View;

    .line 327
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private update()V
    .locals 2

    .line 356
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getOwner()Lde/telekom/epub/business/models/familysharing/MemberData;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 357
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->getFamilyMembers()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->familyMembers:Ljava/util/List;

    .line 358
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v0, v0, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 360
    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharing;->setHasFamily(Z)V

    .line 361
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->finish()V

    .line 363
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView1:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 364
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->memberlistView2:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 365
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->owner:Lde/telekom/epub/business/models/familysharing/MemberData;

    const v1, 0x7f0b00a1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->getMemberListItem(Lde/telekom/epub/business/models/familysharing/MemberData;I)Landroid/view/View;

    move-result-object v0

    .line 366
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 372
    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addView(Landroid/view/View;)V

    .line 373
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->familyMembers:Ljava/util/List;

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addMembers(Ljava/util/List;)V

    .line 374
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->updateAddMemberView()V

    return-void
.end method

.method private updateAddMemberView()V
    .locals 2

    .line 350
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->familyMembers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 351
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addMemberView:Landroid/view/View;

    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method


# virtual methods
.method addMembers(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 336
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/models/familysharing/MemberData;

    const v1, 0x7f0b00a0

    .line 337
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->getMemberListItem(Lde/telekom/epub/business/models/familysharing/MemberData;I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method
