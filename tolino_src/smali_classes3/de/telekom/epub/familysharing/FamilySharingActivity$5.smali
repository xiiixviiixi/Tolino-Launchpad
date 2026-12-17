.class Lde/telekom/epub/familysharing/FamilySharingActivity$5;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->showUnSharedDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

.field final synthetic val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;->val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 196
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;->val$familyMember:Lde/telekom/epub/business/models/familysharing/MemberData;

    iget-object v2, v2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f0e0261

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 197
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->finish()V

    return-void
.end method
