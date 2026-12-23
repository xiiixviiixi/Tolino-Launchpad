.class Lde/telekom/epub/ui/manga/MangaActivity$3;
.super Ljava/lang/Object;
.source "MangaActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaActivity;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    iput p2, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 120
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->filter:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$200(Lde/telekom/epub/ui/manga/MangaActivity;)I

    move-result p1

    iget v0, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->val$idx:I

    if-ne p1, v0, :cond_b

    return-void

    .line 121
    :cond_b
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaActivity;->filter:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$202(Lde/telekom/epub/ui/manga/MangaActivity;I)I

    .line 122
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaActivity;->page:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaActivity;->access$302(Lde/telekom/epub/ui/manga/MangaActivity;I)I

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # operator++ for: Lde/telekom/epub/ui/manga/MangaActivity;->turns:I
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$408(Lde/telekom/epub/ui/manga/MangaActivity;)I

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaActivity;->applyFilter()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$500(Lde/telekom/epub/ui/manga/MangaActivity;)V

    .line 125
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->rootView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$100(Lde/telekom/epub/ui/manga/MangaActivity;)Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaActivity$3;->this$0:Lde/telekom/epub/ui/manga/MangaActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaActivity;->turns:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaActivity;->access$400(Lde/telekom/epub/ui/manga/MangaActivity;)I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_31

    const/4 v0, 0x1

    :cond_31
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 126
    return-void
.end method
