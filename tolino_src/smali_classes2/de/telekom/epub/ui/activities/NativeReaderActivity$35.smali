.class Lde/telekom/epub/ui/activities/NativeReaderActivity$35;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDictionariesPopup()V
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

    .line 2382
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$35;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 2383
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$35;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->showDownloadDictionariesPopup()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7600(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    return-void
.end method
