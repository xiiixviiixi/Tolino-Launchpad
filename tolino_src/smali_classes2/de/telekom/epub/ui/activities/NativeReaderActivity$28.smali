.class Lde/telekom/epub/ui/activities/NativeReaderActivity$28;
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

    .line 1970
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->val$fontClickListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1972
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    move-result p1

    if-lez p1, :cond_1a

    .line 1973
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # operator-- for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->fontPageIndex:I
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7210(Lde/telekom/epub/ui/activities/NativeReaderActivity;)I

    .line 1974
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->val$fontClickListener:Landroid/view/View$OnClickListener;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->buildFontSelectPage(Landroid/view/View$OnClickListener;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7300(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V

    .line 1975
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$28;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v0, 0x1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontSelectHeight(Z)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 1977
    :cond_1a
    return-void
.end method
