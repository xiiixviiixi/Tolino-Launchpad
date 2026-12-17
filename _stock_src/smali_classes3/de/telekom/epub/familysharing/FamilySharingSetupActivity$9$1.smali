.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->onStepStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 241
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->finish()V

    return-void
.end method
