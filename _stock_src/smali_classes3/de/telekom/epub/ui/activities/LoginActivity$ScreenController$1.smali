.class Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->hideProgressDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 371
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    return-void
.end method
