.class Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationMenuChapterBarClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 819
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 819
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 823
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_1

    .line 824
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_0

    .line 825
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1, v2}, Lde/telekom/epub/dom/interfaces/Document;->getTocPageNext(Z)D

    move-result-wide v3

    .line 826
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1, v3, v4, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(DZ)V

    .line 828
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/TocListAdapter;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 829
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 830
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/TocListAdapter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object p1

    .line 831
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V

    goto :goto_0

    .line 833
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 834
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_2

    .line 835
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1, v2}, Lde/telekom/epub/dom/interfaces/Document;->getTocPagePrevious(Z)D

    move-result-wide v3

    .line 836
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1, v3, v4, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(DZ)V

    .line 838
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/TocListAdapter;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 839
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result p1

    if-lez p1, :cond_3

    .line 840
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 841
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/TocListAdapter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object p1

    .line 842
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V

    goto :goto_0

    .line 844
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    check-cast p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPage()V

    goto :goto_0

    .line 847
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 848
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 849
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleTOCButtonClick()V

    :cond_5
    :goto_0
    return-void
.end method
