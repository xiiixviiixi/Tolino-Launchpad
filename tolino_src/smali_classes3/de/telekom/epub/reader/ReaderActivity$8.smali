.class Lde/telekom/epub/reader/ReaderActivity$8;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->showRecommendations(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;

.field final synthetic val$recommendations:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;Ljava/util/List;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$8;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderActivity$8;->val$recommendations:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 354
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$8;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/ReaderActivity;->access$502(Lde/telekom/epub/reader/ReaderActivity;Z)Z

    .line 355
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$8;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$400(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderActivity$8;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderActivity;->access$600(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 356
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$8;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$600(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderActivity$8;->val$recommendations:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/ReaderActivity;->access$700(Lde/telekom/epub/reader/ReaderActivity;Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method
