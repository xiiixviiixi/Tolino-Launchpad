.class Lde/telekom/epub/ui/activities/NativeReaderActivity$20;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->fitFontMoreLabel(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$label:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1487
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;->val$label:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 1490
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$20;->val$label:Landroid/widget/TextView;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFittedFontLabel(Landroid/widget/TextView;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/widget/TextView;)V

    .line 1491
    return-void
.end method
