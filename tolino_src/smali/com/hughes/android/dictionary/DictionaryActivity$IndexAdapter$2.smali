.class Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;
.super Ljava/lang/Object;
.source "DictionaryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

.field final synthetic val$htmlEntries:Ljava/util/List;

.field final synthetic val$htmlTextToHighlight:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iput-object p2, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->val$htmlEntries:Ljava/util/List;

    iput-object p3, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->val$htmlTextToHighlight:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 206
    iget-object p1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->val$htmlEntries:Ljava/util/List;

    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->index:Lcom/hughes/android/dictionary/engine/Index;

    iget-object v0, v0, Lcom/hughes/android/dictionary/engine/Index;->shortName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->htmlBody(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 208
    iget-object v0, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->this$1:Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;

    iget-object v0, v0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter;->this$0:Lcom/hughes/android/dictionary/DictionaryActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "<html><head></head><body>%s</body></html>"

    .line 209
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/hughes/android/dictionary/DictionaryActivity$IndexAdapter$2;->val$htmlTextToHighlight:Ljava/lang/String;

    .line 208
    invoke-static {p1, v1, v2}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->getHtmlIntent(Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Lcom/hughes/android/dictionary/DictionaryActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
