.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 136
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method

.method private onBackwardButtonClicked()V
    .locals 2

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->goBack()V

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    :cond_0
    return-void
.end method

.method private onBookmarkButtonClicked()V
    .locals 4

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomEditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$800(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const-class v3, Lde/telekom/epub/ui/activities/menu/BrowserBookmarksActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    const-string v2, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_URL"

    .line 160
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->getTitle()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_TITLE"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 163
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private onClearUrlButtonClicked()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "user cleared input field"

    .line 211
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 212
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 213
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 214
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 215
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 217
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    .line 218
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->progressChanged(I)V

    .line 219
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 220
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomEditText;->requestFocus()Z

    .line 221
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 222
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private onForwardButtonClicked()V
    .locals 2

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->canGoForward()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->goForward()V

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    :cond_0
    return-void
.end method

.method private onReloadButtonClicked()V
    .locals 3

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    .line 204
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TolinoWebView;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TolinoWebView;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private onRotationButtonClicked()V
    .locals 4

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/dialog/RotationDialog;

    move-result-object v0

    if-nez v0, :cond_0

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    new-instance v1, Lde/telekom/epub/ui/dialog/RotationDialog;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;)V

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/dialog/RotationDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1002(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/dialog/RotationDialog;)Lde/telekom/epub/ui/dialog/RotationDialog;

    .line 179
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/dialog/RotationDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLastScreenOrientationBrowser()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/RotationDialog;->setCurrentSelectedOrientation(I)V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/dialog/RotationDialog;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->show()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 141
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onBookmarkButtonClicked()V

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 143
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onRotationButtonClicked()V

    goto :goto_0

    .line 144
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 145
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onReloadButtonClicked()V

    goto :goto_0

    .line 146
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 147
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onClearUrlButtonClicked()V

    goto :goto_0

    .line 148
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 149
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onBackwardButtonClicked()V

    goto :goto_0

    .line 150
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 151
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;->onForwardButtonClicked()V

    :cond_5
    :goto_0
    return-void
.end method
