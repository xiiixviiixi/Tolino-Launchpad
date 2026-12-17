.class Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 252
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1300(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1400(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
