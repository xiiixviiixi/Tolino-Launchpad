.class Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;
.super Ljava/lang/Object;
.source "RefreshTestActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/RefreshTestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshMaskSelectListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/RefreshTestActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/debug/RefreshTestActivity;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/debug/RefreshTestActivity;Lde/telekom/epub/debug/RefreshTestActivity$1;)V
    .locals 0

    .line 187
    invoke-direct {p0, p1}, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;-><init>(Lde/telekom/epub/debug/RefreshTestActivity;)V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-eqz p3, :cond_4

    const/4 p1, 0x1

    if-eq p3, p1, :cond_3

    const/4 p1, 0x2

    if-eq p3, p1, :cond_2

    const/4 p1, 0x3

    if-eq p3, p1, :cond_1

    const/4 p1, 0x4

    if-eq p3, p1, :cond_0

    goto :goto_0

    .line 205
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/high16 p2, 0x200000

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 202
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/high16 p2, 0x400000

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 199
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/16 p2, 0x400

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 196
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/high16 p2, -0x80000000

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    goto :goto_0

    .line 193
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    :goto_0
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 212
    iget-object p1, p0, Lde/telekom/epub/debug/RefreshTestActivity$RefreshMaskSelectListener;->this$0:Lde/telekom/epub/debug/RefreshTestActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/debug/RefreshTestActivity;->access$502(Lde/telekom/epub/debug/RefreshTestActivity;I)I

    return-void
.end method
