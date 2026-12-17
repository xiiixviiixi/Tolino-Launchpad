.class public Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;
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
    name = "StartShopAction"
.end annotation


# instance fields
.field private promtLogin:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V
    .locals 0

    .line 134
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 132
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->promtLogin:Z

    .line 135
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->promtLogin:Z

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 2

    .line 140
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShop()Ljava/lang/String;

    move-result-object v0

    .line 141
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->promtLogin:Z

    if-eqz v1, :cond_0

    .line 142
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/utils/Utils;->promtLogin(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 144
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
