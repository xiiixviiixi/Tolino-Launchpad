.class Lde/telekom/epub/debug/DebugOptionsActivity$1;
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

    .line 143
    iput-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$1;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 146
    iget-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$1;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 147
    iget-object v0, p0, Lde/telekom/epub/debug/DebugOptionsActivity$1;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_0

    .line 148
    iget-object p1, p0, Lde/telekom/epub/debug/DebugOptionsActivity$1;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/debug/DebugOptionsActivity$1;->this$0:Lde/telekom/epub/debug/DebugOptionsActivity;

    invoke-static {v0}, Lde/telekom/epub/debug/DebugOptionsActivity;->access$000(Lde/telekom/epub/debug/DebugOptionsActivity;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    add-int/2addr p1, v1

    invoke-virtual {v0, p1, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    :goto_0
    return-void
.end method
