.class public Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "StartLoginAction"
.end annotation


# instance fields
.field private startHomeActivityAfterLogin:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V
    .locals 0

    .line 118
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 116
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->startHomeActivityAfterLogin:Z

    .line 119
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->startHomeActivityAfterLogin:Z

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 3

    .line 124
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const-class v2, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->startHomeActivityAfterLogin:Z

    const-string v2, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 126
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
