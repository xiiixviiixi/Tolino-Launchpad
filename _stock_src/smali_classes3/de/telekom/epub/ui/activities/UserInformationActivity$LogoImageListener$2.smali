.class Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;
.super Ljava/lang/Object;
.source "UserInformationActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$700(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$800(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 105
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$800(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$700(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$800(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method
