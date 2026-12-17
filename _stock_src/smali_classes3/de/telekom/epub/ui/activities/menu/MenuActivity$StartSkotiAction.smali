.class Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;
.super Ljava/lang/Object;
.source "MenuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/MenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StartSkotiAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 1

    .line 181
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-nez v0, :cond_0

    .line 182
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->promptSkotiLogin(Landroid/app/Activity;)V

    goto :goto_0

    .line 184
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;->this$0:Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-static {v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiSection(Landroid/content/Context;)V

    :goto_0
    return-void
.end method
