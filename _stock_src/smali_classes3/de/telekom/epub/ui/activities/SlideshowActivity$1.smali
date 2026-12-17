.class Lde/telekom/epub/ui/activities/SlideshowActivity$1;
.super Ljava/lang/Object;
.source "SlideshowActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SlideshowActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$1;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDemoError()V
    .locals 10

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity$1;->this$0:Lde/telekom/epub/ui/activities/SlideshowActivity;

    new-instance v6, Lde/telekom/epub/ui/activities/SlideshowActivity$1$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/SlideshowActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/SlideshowActivity$1;)V

    const-string v1, "Error"

    const-string v2, "A problem occured with the Pos mode config"

    const-string v3, ""

    const-string v4, ""

    const-string v5, "Ok"

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
