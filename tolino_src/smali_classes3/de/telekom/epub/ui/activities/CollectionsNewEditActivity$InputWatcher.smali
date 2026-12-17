.class Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;
.super Ljava/lang/Object;
.source "CollectionsNewEditActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$1;)V
    .locals 0

    .line 122
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;-><init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 138
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 140
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_1

    .line 142
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    .line 143
    invoke-static {p2}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$400(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$300(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 146
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_1

    .line 144
    :cond_2
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$InputWatcher;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$000(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_1
    return-void
.end method
