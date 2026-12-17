.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->onCallFinished(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->this$3:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 367
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->this$3:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$logoView:Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->val$result:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 368
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->this$3:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$logoView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 369
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;->this$3:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$resellerName:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
