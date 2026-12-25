.class Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$1;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$1;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 63
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$1;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    # invokes: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->dismiss()V
    invoke-static {p1}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$000(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;)V

    .line 64
    return-void
.end method
