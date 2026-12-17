.class Lde/telekom/epub/skoti/library/SkotiBookContainer$1;
.super Ljava/lang/Object;
.source "SkotiBookContainer.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/library/SkotiBookContainer;->initPagingView(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookContainer$1;->this$0:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 0

    .line 79
    invoke-static {p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->access$002(I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 0

    .line 82
    invoke-static {p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->access$002(I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 0

    .line 85
    invoke-static {p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->access$002(I)I

    return-void
.end method
