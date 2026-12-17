.class Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$1;
.super Ljava/lang/Object;
.source "UserInformationActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$700(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UserInformationActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$800(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
