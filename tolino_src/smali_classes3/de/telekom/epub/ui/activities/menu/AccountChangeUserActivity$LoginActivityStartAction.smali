.class Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;
.super Ljava/lang/Object;
.source "AccountChangeUserActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoginActivityStartAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$1;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 3

    .line 26
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    const-class v2, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    const/4 v2, 0x1

    .line 27
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 28
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->startActivity(Landroid/content/Intent;)V

    .line 29
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->finish()V

    return-void
.end method
