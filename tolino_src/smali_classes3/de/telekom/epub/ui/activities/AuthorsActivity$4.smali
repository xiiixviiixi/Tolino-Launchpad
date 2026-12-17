.class Lde/telekom/epub/ui/activities/AuthorsActivity$4;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;->initTabs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

.field final synthetic val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 402
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabTitle:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 403
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabAuthor:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 404
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->val$tabCollections:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 406
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 407
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/AuthorsActivity;->isActivityStackEmpty:Z

    if-eqz v1, :cond_0

    const-string v1, "de.telekom.epub.intent.EXTRA_IS_ACTIVITY_STACK_EMPTY"

    .line 408
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 410
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startActivity(Landroid/content/Intent;)V

    .line 411
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$4;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->finish()V

    return-void
.end method
