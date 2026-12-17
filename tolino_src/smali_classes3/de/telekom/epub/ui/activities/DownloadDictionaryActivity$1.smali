.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 530
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 531
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method
