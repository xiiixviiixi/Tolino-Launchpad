.class Lde/telekom/epub/ui/activities/AuthorContentActivity$2;
.super Ljava/lang/Object;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 377
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGotoPageRequested(I)V
    .locals 2

    .line 381
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 382
    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$902(I)I

    return-void
.end method

.method public onNextPageRequested(I)V
    .locals 2

    .line 388
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 389
    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$902(I)I

    return-void
.end method

.method public onPreviousPageRequested(I)V
    .locals 2

    .line 395
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 396
    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->access$902(I)I

    return-void
.end method
