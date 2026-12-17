.class Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;
.super Ljava/lang/Object;
.source "TimeDateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TimeDateDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CloseWithoutSaveAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 74
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseWithoutSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->dismiss()V

    return-void
.end method
