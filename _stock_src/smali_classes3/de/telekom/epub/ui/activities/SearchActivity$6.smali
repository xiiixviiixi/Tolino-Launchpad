.class Lde/telekom/epub/ui/activities/SearchActivity$6;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initTabLocalSearch()V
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

    .line 707
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$6;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 711
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$6;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1402(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 712
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$6;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1000(Lde/telekom/epub/ui/activities/SearchActivity;)V

    .line 713
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$6;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 714
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$6;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$900(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    return-void
.end method
