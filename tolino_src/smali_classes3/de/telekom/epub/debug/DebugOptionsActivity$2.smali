.class Lde/telekom/epub/debug/DebugOptionsActivity$2;
.super Ljava/lang/Object;
.source "DebugOptionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/DebugOptionsActivity;->initNavigationButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/DebugOptionsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/DebugOptionsActivity;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$2;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 157
    iget-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$2;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 159
    iget-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$2;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$2;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {v1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 161
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$2;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {v1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v1, p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    :goto_0
    return-void
.end method
