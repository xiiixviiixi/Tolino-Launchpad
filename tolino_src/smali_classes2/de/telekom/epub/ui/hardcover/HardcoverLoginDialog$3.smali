.class Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$3;
.super Ljava/lang/Object;
.source "HardcoverLoginDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 138
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 141
    iget-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog$3;->this$0:Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->rootView:Landroid/view/View;
    invoke-static {p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;->access$302(Lde/telekom/epub/ui/hardcover/HardcoverLoginDialog;Landroid/view/View;)Landroid/view/View;

    .line 142
    return-void
.end method
