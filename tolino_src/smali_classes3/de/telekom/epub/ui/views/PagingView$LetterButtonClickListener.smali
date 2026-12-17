.class Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/views/PagingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LetterButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/views/PagingView;Lde/telekom/epub/ui/views/PagingView$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;-><init>(Lde/telekom/epub/ui/views/PagingView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$000(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$000(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$PagingViewController;

    move-result-object v0

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 51
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/views/PagingView$PagingViewController;->getPositionForLetter(Ljava/lang/Character;)I

    move-result p1

    goto :goto_0

    .line 54
    :cond_0
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/ui/views/PagingView;->access$100()Ljava/lang/String;

    move-result-object p1

    const-string v0, "pagingViewController==null!"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 p1, -0x1

    :goto_0
    if-eq p1, v1, :cond_2

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$200(Lde/telekom/epub/ui/views/PagingView;)I

    move-result v0

    div-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$300(Lde/telekom/epub/ui/views/PagingView;)I

    move-result v0

    if-eq p1, v0, :cond_2

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$LetterButtonClickListener;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/views/PagingView;->access$400(Lde/telekom/epub/ui/views/PagingView;I)V

    :cond_2
    return-void
.end method
