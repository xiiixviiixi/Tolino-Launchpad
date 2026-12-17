.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->showLeaveFamilyDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

.field final synthetic val$leaveFamilyDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;->val$leaveFamilyDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 262
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$1000(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    .line 263
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$9;->val$leaveFamilyDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
