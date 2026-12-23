.class Lde/telekom/epub/ui/activities/NativeReaderActivity$30;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->bindFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$stockListener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/view/View$OnClickListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2101
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->val$stockListener:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 2103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->clearUserFontPref()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$7500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2104
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->val$stockListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_c

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 2105
    :cond_c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$30;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/app/Dialog;

    move-result-object p1

    .line 2106
    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2107
    :try_start_1a
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_1f

    :catchall_1e
    move-exception p1

    .line 2109
    :cond_1f
    :goto_1f
    return-void
.end method
