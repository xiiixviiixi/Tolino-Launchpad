.class Lde/telekom/epub/ui/game2048/Game2048Header$1;
.super Ljava/lang/Object;
.source "Game2048Header.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/game2048/Game2048Header;->bind()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/game2048/Game2048Header;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/game2048/Game2048Header;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Header$1;->this$0:Lde/telekom/epub/ui/game2048/Game2048Header;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048Header$1;->this$0:Lde/telekom/epub/ui/game2048/Game2048Header;

    # getter for: Lde/telekom/epub/ui/game2048/Game2048Header;->activity:Landroid/app/Activity;
    invoke-static {p1}, Lde/telekom/epub/ui/game2048/Game2048Header;->access$000(Lde/telekom/epub/ui/game2048/Game2048Header;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 42
    return-void
.end method
