.class Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;
.super Ljava/lang/Object;
.source "RotationDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/RotationDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RotationButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/RotationDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/RotationDialog;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/RotationDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/RotationDialog;Lde/telekom/epub/ui/dialog/RotationDialog$1;)V
    .locals 0

    .line 79
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/RotationDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 83
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 85
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/RotationDialog;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->access$102(Lde/telekom/epub/ui/dialog/RotationDialog;I)I

    goto :goto_0

    .line 91
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/RotationDialog;

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->access$102(Lde/telekom/epub/ui/dialog/RotationDialog;I)I

    goto :goto_0

    .line 88
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/RotationDialog;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->access$102(Lde/telekom/epub/ui/dialog/RotationDialog;I)I

    .line 94
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;->this$0:Lde/telekom/epub/ui/dialog/RotationDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/RotationDialog;->access$100(Lde/telekom/epub/ui/dialog/RotationDialog;)I

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->access$200(Lde/telekom/epub/ui/dialog/RotationDialog;I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0806f2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
