.class Lde/telekom/epub/ui/activities/NativeReaderActivity$27;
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

.field final synthetic val$switcher:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/ViewGroup;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1931
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;->val$switcher:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 1934
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;->val$switcher:Landroid/view/ViewGroup;

    instance-of v0, p1, Landroid/widget/ViewSwitcher;

    if-eqz v0, :cond_b

    .line 1935
    check-cast p1, Landroid/widget/ViewSwitcher;

    invoke-virtual {p1}, Landroid/widget/ViewSwitcher;->showPrevious()V

    .line 1937
    :cond_b
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$27;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const/4 v0, 0x0

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyFontSelectHeight(Z)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7100(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 1940
    goto :goto_1a

    .line 1938
    :catchall_12
    move-exception p1

    .line 1939
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "font back failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1941
    :goto_1a
    return-void
.end method
