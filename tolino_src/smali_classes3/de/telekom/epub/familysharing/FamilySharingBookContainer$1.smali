.class Lde/telekom/epub/familysharing/FamilySharingBookContainer$1;
.super Ljava/lang/Object;
.source "FamilySharingBookContainer.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingBookContainer;->initPagingView(Ljava/lang/String;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingBookContainer;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 0

    .line 66
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$002(I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 0

    .line 69
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$002(I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 0

    .line 72
    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$002(I)I

    return-void
.end method
