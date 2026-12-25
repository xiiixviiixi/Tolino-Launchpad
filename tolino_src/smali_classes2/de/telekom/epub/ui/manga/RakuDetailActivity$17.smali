.class Lde/telekom/epub/ui/manga/RakuDetailActivity$17;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$ch:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 842
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;->val$ch:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 845
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$17;->val$ch:Lorg/json/JSONObject;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->openChapter(Lorg/json/JSONObject;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)V

    .line 846
    return-void
.end method
