.class Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1602(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 211
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1500(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 212
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->hideProgressDialog()V

    .line 214
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const v2, 0x7f0e042b

    .line 215
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    return-void
.end method
