.class final Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;
.super Ljava/lang/Object;
.source "DownloadDictionaryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "WifiDialogNegativeButton"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;)V
    .locals 0

    .line 364
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 368
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 369
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener$WifiDialogNegativeButton;->this$1:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method
