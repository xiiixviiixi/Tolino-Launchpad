.class Lde/telekom/epub/ui/manga/AniListQrDialog$1;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListQrDialog;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListQrDialog;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$1;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$1;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->dismiss()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$000(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 68
    return-void
.end method
