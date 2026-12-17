.class Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;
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
    name = "NavigationMenuClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 861
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 861
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 865
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne p1, v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 866
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 867
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    if-ne p1, v0, :cond_0

    .line 868
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    check-cast p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setResetStartPage(Z)V

    .line 869
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    goto :goto_0

    .line 870
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result p1

    if-eq p1, v2, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 871
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    if-eq p1, v0, :cond_2

    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 872
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-eq p1, v0, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 873
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(D)V

    .line 875
    :cond_3
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    goto/16 :goto_2

    .line 876
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_9

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_9

    .line 877
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 878
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    if-ne p1, v0, :cond_5

    .line 879
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    check-cast p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->setResetStartPage(Z)V

    .line 880
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    goto :goto_1

    .line 881
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result p1

    if-eq p1, v2, :cond_6

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 882
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    if-eq p1, v0, :cond_7

    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 883
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-eq p1, v0, :cond_7

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 884
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(D)V

    .line 886
    :cond_8
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    goto :goto_2

    .line 887
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$4500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-ne p1, v0, :cond_a

    .line 888
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 889
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_a
    :goto_2
    return-void
.end method
