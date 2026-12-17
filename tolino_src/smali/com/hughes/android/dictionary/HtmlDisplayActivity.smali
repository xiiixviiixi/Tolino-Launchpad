.class public final Lcom/hughes/android/dictionary/HtmlDisplayActivity;
.super Landroid/app/Activity;
.source "HtmlDisplayActivity.java"


# static fields
.field static final HTML:Ljava/lang/String; = "html"

.field static final HTML_RES:Ljava/lang/String; = "html_res"

.field static final LOG:Ljava/lang/String; = "QuickDic"

.field static final SHOW_OK_BUTTON:Ljava/lang/String; = "showOKButton"

.field static final TEXT_TO_HIGHLIGHT:Ljava/lang/String; = "textToHighlight"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static getHtmlIntent(Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;
    .locals 3

    .line 40
    const-class v0, Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 41
    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "html"

    .line 42
    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string/jumbo p0, "textToHighlight"

    .line 43
    invoke-virtual {v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string/jumbo p0, "showOKButton"

    .line 44
    invoke-virtual {v1, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v1
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    sget p1, Lcom/hughes/android/dictionary/R$layout;->html_display_activity:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->setContentView(I)V

    .line 55
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "html_res"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v1, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/hughes/util/StringUtil;->readToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "html"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 62
    :goto_0
    sget v0, Lcom/hughes/android/dictionary/R$id;->webView:I

    invoke-virtual {p0, v0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/hughes/android/dictionary/MyWebView;

    const-string/jumbo v1, "text/html"

    const-string/jumbo v2, "utf-8"

    .line 63
    invoke-virtual {v0, p1, v1, v2}, Lcom/hughes/android/dictionary/MyWebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    iput-object p0, v0, Lcom/hughes/android/dictionary/MyWebView;->activity:Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    .line 66
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string/jumbo v0, "textToHighlight"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string v0, ""

    .line 67
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NOT Highlighting text: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QuickDic"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    :cond_1
    sget p1, Lcom/hughes/android/dictionary/R$id;->okButton:I

    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 75
    new-instance v0, Lcom/hughes/android/dictionary/HtmlDisplayActivity$1;

    invoke-direct {v0, p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity$1;-><init>(Lcom/hughes/android/dictionary/HtmlDisplayActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    const-string/jumbo v2, "showOKButton"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    const/16 v0, 0x8

    .line 83
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    :cond_2
    return-void
.end method
