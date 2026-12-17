.class Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Lde/telekom/epub/application/SDCardHelper$DecompressionProgressChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DictionaryDecompressionChangedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;)V
    .locals 0

    .line 196
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;)V

    return-void
.end method


# virtual methods
.method public finalizing()V
    .locals 2

    .line 200
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDecompressionChanged(JJ)V
    .locals 8

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    new-instance v7, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener$2;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;JJ)V

    invoke-virtual {v0, v7}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
