.class Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;
.super Ljava/lang/Object;
.source "DictionaryPagingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/DictionaryPagingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LetterButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/views/DictionaryPagingView;Lde/telekom/epub/ui/views/DictionaryPagingView$1;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;-><init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 32
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$000(Lde/telekom/epub/ui/views/DictionaryPagingView;)Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$000(Lde/telekom/epub/ui/views/DictionaryPagingView;)Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;

    move-result-object v0

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 34
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 33
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView$PagingViewController;->getPositionForLetter(Ljava/lang/Character;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    if-eq p1, v1, :cond_1

    .line 37
    div-int/lit8 p1, p1, 0x5

    add-int/lit8 p1, p1, 0x1

    .line 38
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$100(Lde/telekom/epub/ui/views/DictionaryPagingView;)I

    move-result v0

    if-eq p1, v0, :cond_1

    .line 39
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$200(Lde/telekom/epub/ui/views/DictionaryPagingView;I)V

    :cond_1
    return-void
.end method
