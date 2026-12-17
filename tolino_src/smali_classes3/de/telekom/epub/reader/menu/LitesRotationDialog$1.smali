.class Lde/telekom/epub/reader/menu/LitesRotationDialog$1;
.super Ljava/lang/Object;
.source "LitesRotationDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/LitesRotationDialog;->initApplyButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/LitesRotationDialog;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 104
    iget-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->cancel()V

    .line 105
    iget-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$000(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$000(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$100(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 106
    iget-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$200(Lde/telekom/epub/reader/menu/LitesRotationDialog;)Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$000(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I

    move-result v0

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;->rotateTo(I)V

    :cond_0
    return-void
.end method
