.class Lde/telekom/epub/ui/zlib/ZlibActivity$12;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->renderPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

.field final synthetic val$book:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$12;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$12;->val$book:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 466
    iget-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$12;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$12;->val$book:Lorg/json/JSONObject;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->downloadBook(Lorg/json/JSONObject;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2200(Lde/telekom/epub/ui/zlib/ZlibActivity;Lorg/json/JSONObject;)V

    .line 467
    return-void
.end method
