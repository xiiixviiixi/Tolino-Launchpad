.class Lde/telekom/epub/ui/activities/SearchActivity$5;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initSearchResultBibliothekList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 686
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$5;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOpenReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$5;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
