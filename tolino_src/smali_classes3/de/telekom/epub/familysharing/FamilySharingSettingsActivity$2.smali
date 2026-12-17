.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$2;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->showEditNicknameDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 103
    iget-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {p2, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$400(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/content/DialogInterface;)V

    .line 104
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
