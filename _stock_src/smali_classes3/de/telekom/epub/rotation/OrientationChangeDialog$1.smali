.class Lde/telekom/epub/rotation/OrientationChangeDialog$1;
.super Ljava/lang/Object;
.source "OrientationChangeDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/rotation/OrientationChangeDialog;->initPagingButtonDismissLister()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/rotation/OrientationChangeDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/rotation/OrientationChangeDialog;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeDialog$1;->this$0:Lde/telekom/epub/rotation/OrientationChangeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    packed-switch p2, :pswitch_data_0

    const/4 p1, 0x0

    return p1

    .line 62
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeDialog$1;->this$0:Lde/telekom/epub/rotation/OrientationChangeDialog;

    invoke-virtual {p1}, Lde/telekom/epub/rotation/OrientationChangeDialog;->dismiss()V

    const/4 p1, 0x1

    return p1

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
