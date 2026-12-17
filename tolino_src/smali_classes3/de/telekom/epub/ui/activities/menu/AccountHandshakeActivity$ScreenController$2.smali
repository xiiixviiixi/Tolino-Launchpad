.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;->toogleProgressDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

.field final synthetic val$showProgressDialog:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;Z)V
    .locals 0

    .line 374
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;->val$showProgressDialog:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 378
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;->val$showProgressDialog:Z

    if-eqz v0, :cond_0

    .line 379
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showProgressDialog(ZZ)V

    goto :goto_0

    .line 381
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->hideProgressDialog()V

    :goto_0
    return-void
.end method
