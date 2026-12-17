.class Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;
.super Ljava/lang/Object;
.source "DictionaryIndexAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->getPossibleLinkToHtmlEntryView(ZLjava/lang/String;ZLjava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Landroid/widget/TableLayout;)Landroid/widget/TableLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

.field final synthetic val$htmlEntries:Ljava/util/List;

.field final synthetic val$htmlTextToHighlight:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->val$htmlEntries:Ljava/util/List;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->val$htmlTextToHighlight:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 347
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->this$0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->access$100(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->val$htmlEntries:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$2;->val$htmlTextToHighlight:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;->onItemLinkClicked(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method
