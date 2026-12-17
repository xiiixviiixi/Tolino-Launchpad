.class Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->hideProgressDialog()V

    .line 242
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    .line 251
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    goto :goto_1

    .line 245
    :cond_2
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    .line 246
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->executeClickAction()V

    :goto_1
    return-void
.end method
