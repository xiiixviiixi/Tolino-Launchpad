.class Lde/telekom/epub/ui/activities/NativeReaderActivity$50;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildCustomizePanel(Landroid/widget/LinearLayout;)V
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

    .line 3373
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$50;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 3375
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$50;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->customizeUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 3376
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$50;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->setRefreshBlackFlash(Z)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9400(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 3377
    return-void
.end method
