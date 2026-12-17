.class Lde/telekom/epub/reader/menu/LitesRotationDialog$2;
.super Ljava/lang/Object;
.source "LitesRotationDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/LitesRotationDialog;->getOnRotationClickListener()Landroid/view/View$OnClickListener;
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

    .line 114
    iput-object p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$2;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 117
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog$2;->this$0:Lde/telekom/epub/reader/menu/LitesRotationDialog;

    check-cast p1, Landroid/widget/RadioButton;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->access$300(Lde/telekom/epub/reader/menu/LitesRotationDialog;Landroid/widget/RadioButton;)V

    return-void
.end method
