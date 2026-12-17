.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->showJoinErrorDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

.field final synthetic val$joinErrorDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Landroid/app/Dialog;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;->val$joinErrorDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 249
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->finish()V

    .line 250
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$5;->val$joinErrorDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
