.class Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->onSearchFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1602(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1500(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 244
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->hideProgressDialog()V

    .line 246
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$500(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1700(Lde/telekom/epub/ui/activities/SearchActivity;)V

    :cond_2
    return-void
.end method
