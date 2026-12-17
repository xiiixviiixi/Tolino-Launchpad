.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->update()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 369
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    const v1, 0x7f0e0237

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method
