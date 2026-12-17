.class Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkConnectionCheckListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V
    .locals 2

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NetworkConnectionCheckListener - NetworkConnectionCheckListener searchText: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShopSearch()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 117
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1102(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1300(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$700(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 4

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1502(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->hideProgressDialog()V

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 132
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1300(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const v3, 0x7f0e042d

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1300(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$700(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
