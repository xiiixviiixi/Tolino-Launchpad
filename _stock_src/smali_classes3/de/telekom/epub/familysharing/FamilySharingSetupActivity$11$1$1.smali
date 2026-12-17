.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onCallFinished(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 364
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->this$2:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

    iget-object v0, v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 351
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;->onCallFinished(Landroid/graphics/Bitmap;)V

    return-void
.end method
