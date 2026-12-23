.class Lde/telekom/epub/ui/activities/NativeReaderActivity$52;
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

    .line 3359
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$52;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 3361
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$52;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pageTurnsSinceRefresh:I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$2202(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)I

    .line 3362
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$52;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->requestEinkFullRefresh()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$9500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 3363
    return-void
.end method
