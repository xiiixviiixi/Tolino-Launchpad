.class Lde/telekom/epub/ui/activities/NativeReaderActivity$21;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->addTypographyOptionRow(Landroid/widget/LinearLayout;ILjava/lang/String;[I[Landroid/view/View;Z)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$indentRow:Z

.field final synthetic val$pick:I

.field final synthetic val$steps:[I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;[IIZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1588
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$steps:[I

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$pick:I

    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$indentRow:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1590
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$steps:[I

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$pick:I

    aget p1, p1, v0

    .line 1591
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->val$indentRow:Z

    if-eqz v0, :cond_17

    .line 1592
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->firstIndentPct:I
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5802(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 1593
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v1, "first_indent"

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationInt(Ljava/lang/String;I)V
    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    goto :goto_23

    .line 1595
    :cond_17
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->paraSpacingPct:I
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6002(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 1596
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v1, "para_spacing"

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationInt(Ljava/lang/String;I)V
    invoke-static {v0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5900(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V

    .line 1598
    :goto_23
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncTypographyUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1599
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$21;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1600
    return-void
.end method
