.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UrlOnEditorFocusChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 901
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 901
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    .line 905
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p2, :cond_1

    .line 907
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 908
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 909
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const-string p2, "http://www.google.de"

    .line 910
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p1, ""

    .line 912
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 915
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    const-string v0, "javascript:document.activeElement.blur();"

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TolinoWebView;->loadUrl(Ljava/lang/String;)V

    .line 916
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TelekomEditText;->requestFocus()Z

    .line 917
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomEditText;->setSelection(I)V

    goto :goto_0

    .line 919
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 920
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 921
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method
