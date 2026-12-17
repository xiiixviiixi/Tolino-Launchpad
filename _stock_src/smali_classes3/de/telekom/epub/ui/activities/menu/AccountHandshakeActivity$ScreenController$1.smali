.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$1;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;->toogleNativeHeader(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;Z)V
    .locals 0

    .line 355
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$1;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$800(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$1;->val$enabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
