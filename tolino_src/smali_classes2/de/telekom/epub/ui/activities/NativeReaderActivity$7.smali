.class Lde/telekom/epub/ui/activities/NativeReaderActivity$7;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->ensureSelectionBar()V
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

    .line 902
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$7;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 903
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$7;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->doTranslate()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    return-void
.end method
