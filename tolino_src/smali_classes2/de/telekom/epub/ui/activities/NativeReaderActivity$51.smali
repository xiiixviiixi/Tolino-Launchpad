.class Lde/telekom/epub/ui/activities/NativeReaderActivity$51;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 3353
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$51;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 3355
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$51;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2202(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 3356
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$51;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v0, 0x1

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh(Z)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9400(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V

    .line 3357
    return-void
.end method
