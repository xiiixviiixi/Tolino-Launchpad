.class Lde/telekom/epub/ui/activities/NativeReaderActivity$2;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 2

    .line 251
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$2;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 254
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$2;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->handlePageTouch(Landroid/view/MotionEvent;)Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
