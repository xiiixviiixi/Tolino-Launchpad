.class Lde/telekom/epub/ui/activities/HomeActivity$9;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->initializeLightButtonOnHomescreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 1069
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$9;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1073
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$9;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    # Header light button: toggle the front light instead of opening the page.
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$9;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LightButton;->toggle(Landroid/app/Activity;)V

    return-void
.end method
