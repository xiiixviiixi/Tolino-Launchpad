.class Lde/telekom/epub/ui/activities/NativeReaderActivity$29;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->setupFontSelectPage(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$fontClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1979
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->val$fontClickListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1981
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontDialogNames:[Ljava/lang/String;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    add-int/lit8 p1, p1, 0x14

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    div-int/lit8 p1, p1, 0x14

    .line 1982
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result v1

    sub-int/2addr p1, v0

    if-ge v1, p1, :cond_27

    .line 1983
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # operator++ for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7208(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    .line 1984
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->val$fontClickListener:Landroid/view/View$OnClickListener;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    .line 1985
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$29;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontSelectHeight(Z)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 1987
    :cond_27
    return-void
.end method
