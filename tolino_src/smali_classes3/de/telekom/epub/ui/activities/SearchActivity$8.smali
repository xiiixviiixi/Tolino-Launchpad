.class Lde/telekom/epub/ui/activities/SearchActivity$8;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initTabShopSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 741
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 745
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/SearchActivity;->isConfigLoaded:Z

    if-eqz p1, :cond_0

    .line 746
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1402(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 747
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1000(Lde/telekom/epub/ui/activities/SearchActivity;)V

    .line 748
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 749
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$900(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 750
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const v1, 0x7f0e042e

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 751
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$600(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$2100(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 754
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$8;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->showNoResellerConfigDialog()V

    :cond_1
    :goto_0
    return-void
.end method
