.class Lde/telekom/epub/search/ControllerSearchResult$3;
.super Ljava/lang/Object;
.source "ControllerSearchResult.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearchResult;->setSearchResultPageText(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearchResult;

.field final synthetic val$string:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearchResult$3;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    iput-object p2, p0, Lde/telekom/epub/search/ControllerSearchResult$3;->val$string:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 171
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearchResult$3;->this$0:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-static {v0}, Lde/telekom/epub/search/ControllerSearchResult;->access$200(Lde/telekom/epub/search/ControllerSearchResult;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearchResult$3;->val$string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
