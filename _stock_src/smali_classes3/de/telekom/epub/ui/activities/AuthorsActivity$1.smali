.class Lde/telekom/epub/ui/activities/AuthorsActivity$1;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 323
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 2

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 328
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$802(Lde/telekom/epub/ui/activities/AuthorsActivity;I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 2

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 335
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$802(Lde/telekom/epub/ui/activities/AuthorsActivity;I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 2

    .line 341
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$802(Lde/telekom/epub/ui/activities/AuthorsActivity;I)I

    return-void
.end method
