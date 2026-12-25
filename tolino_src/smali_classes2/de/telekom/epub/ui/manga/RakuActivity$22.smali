.class Lde/telekom/epub/ui/manga/RakuActivity$22;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->showSuggestions(Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;

.field final synthetic val$pickTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 924
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$22;->val$pickTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 927
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$22;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$22;->val$pickTitle:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->pickSuggestion(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$3000(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 928
    return-void
.end method
