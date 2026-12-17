.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onRotationButtonClicked()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRotationChanged(I)V
    .locals 1

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-eq p1, v0, :cond_0

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setRequestedOrientation(I)V

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastScreenOrientationBrowser(I)V

    :cond_0
    return-void
.end method
