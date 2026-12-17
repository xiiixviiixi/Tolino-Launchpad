.class final Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;
.super Ljava/lang/Object;
.source "DialogUtil.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/view/dialogs/DialogUtil;->getFinishedReadingSampleDialog(Landroid/content/Context;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$no:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$no:Landroid/content/DialogInterface$OnClickListener;

    iput-object p2, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 41
    iget-object p2, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$no:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, 0x0

    invoke-interface {p2, p1, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 42
    iget-object p1, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$context:Landroid/content/Context;

    iget-object p2, p0, Lde/telekom/epub/reader/view/dialogs/DialogUtil$1;->val$url:Ljava/lang/String;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
