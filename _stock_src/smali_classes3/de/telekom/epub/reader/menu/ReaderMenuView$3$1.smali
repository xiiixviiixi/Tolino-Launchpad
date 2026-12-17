.class Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView$3;->onImageLoaded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView$3;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "# Cover loaded asynchronously"

    .line 426
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 427
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$3;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/ReaderMenuView$3;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$3;

    iget-object v1, v1, Lde/telekom/epub/reader/menu/ReaderMenuView$3;->val$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1100(Lde/telekom/epub/reader/menu/ReaderMenuView;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    return-void
.end method
