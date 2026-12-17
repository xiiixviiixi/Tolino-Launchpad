.class Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->setShopSearchResults(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

.field final synthetic val$searchResultCount:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity$SearchController;Ljava/lang/String;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->val$searchResultCount:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 275
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->val$searchResultCount:Ljava/lang/String;

    if-eqz v0, :cond_0

    const v1, 0x7f0e042e

    .line 277
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 278
    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v4, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 280
    :catch_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    :goto_0
    return-void
.end method
