.class Lde/telekom/epub/ui/manga/AniListQrDialog$2;
.super Ljava/lang/Object;
.source "AniListQrDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$2;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/manga/AniListQrDialog$2;->this$0:Lde/telekom/epub/ui/manga/AniListQrDialog;

    # invokes: Lde/telekom/epub/ui/manga/AniListQrDialog;->handleDismiss()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListQrDialog;->access$100(Lde/telekom/epub/ui/manga/AniListQrDialog;)V

    .line 80
    return-void
.end method
