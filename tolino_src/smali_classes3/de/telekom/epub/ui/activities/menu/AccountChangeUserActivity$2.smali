.class Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$2;
.super Ljava/lang/Object;
.source "AccountChangeUserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;->initCommenViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 59
    new-instance p1, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity;Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$1;)V

    .line 60
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountChangeUserActivity$LoginActivityStartAction;->executeClickAction()V

    return-void
.end method
