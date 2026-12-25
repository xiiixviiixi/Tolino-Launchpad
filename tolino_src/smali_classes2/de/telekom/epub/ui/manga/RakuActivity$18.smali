.class Lde/telekom/epub/ui/manga/RakuActivity$18;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->renderList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$m:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 732
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$18;->val$m:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 735
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$18;->val$m:Lorg/json/JSONObject;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->openDetail(Lorg/json/JSONObject;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2200(Lde/telekom/epub/ui/manga/RakuActivity;Lorg/json/JSONObject;)V

    .line 736
    return-void
.end method
