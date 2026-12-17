.class Lde/telekom/epub/rotation/OrientationChangeDialog$2;
.super Ljava/lang/Object;
.source "OrientationChangeDialog.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/rotation/OrientationChangeDialog;->initViews()V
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

    .line 84
    iput-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeDialog$2;->this$0:Lde/telekom/epub/rotation/OrientationChangeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 87
    iget-object p1, p0, Lde/telekom/epub/rotation/OrientationChangeDialog$2;->this$0:Lde/telekom/epub/rotation/OrientationChangeDialog;

    invoke-virtual {p1}, Lde/telekom/epub/rotation/OrientationChangeDialog;->dismiss()V

    const/4 p1, 0x0

    return p1
.end method
