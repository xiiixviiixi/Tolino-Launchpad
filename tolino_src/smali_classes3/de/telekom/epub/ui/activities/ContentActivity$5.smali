.class Lde/telekom/epub/ui/activities/ContentActivity$5;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 571
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 2

    .line 575
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 576
    invoke-static {p1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$1302(I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 2

    .line 582
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 583
    invoke-static {p1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$1302(I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 2

    .line 589
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$5;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 590
    invoke-static {p1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$1302(I)I

    return-void
.end method
