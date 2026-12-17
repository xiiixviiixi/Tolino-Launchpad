.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleCloseButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

.field final synthetic val$quitDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Landroid/app/Dialog;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;->val$quitDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 198
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->finish()V

    .line 199
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$4;->val$quitDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
