.class Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 265
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener$2;->val$result:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1500(Lde/telekom/epub/ui/activities/HomeActivity;Landroid/graphics/Bitmap;)V

    return-void
.end method
