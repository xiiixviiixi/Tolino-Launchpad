.class Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeleteInputButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 75
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DeleteInputButtonClickListener - onClick"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 78
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/view/inputmethod/InputMethodManager;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->clearPaging()V

    .line 80
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$400(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$502(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/util/List;)Ljava/util/List;

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$602(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 83
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$700(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/RelativeLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const v0, 0x7f0e042e

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const v1, 0x7f0e042c

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 88
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 92
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$900(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1000(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method
