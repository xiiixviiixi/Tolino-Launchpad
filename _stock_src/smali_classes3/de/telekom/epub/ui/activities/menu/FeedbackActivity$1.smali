.class Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->initEditTexts()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->access$100(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)Landroid/widget/Button;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->access$000(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
