.class final Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FileDownloadListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 771
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 771
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    .line 776
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    aput-object p4, p2, v0

    .line 777
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p5

    const/4 p6, 0x2

    aput-object p5, p2, p6

    const/4 p5, 0x3

    aput-object p3, p2, p5

    const-string p5, "onDownloadStart with url: %s , mimetype: %s, contentLength: %s, contentDisposition: %s"

    invoke-static {p5, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 778
    invoke-static {p4}, Lde/telekom/epub/business/types/DocumentType;->isSupportedMimeType(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 779
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 780
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView;->setVisibility(I)V

    .line 781
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TolinoWebView;->goBack()V

    .line 782
    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3102(Z)Z

    .line 783
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TolinoWebView;->getUrl()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 784
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2, p1, p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 788
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "filename="

    .line 790
    invoke-virtual {p3, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_3

    add-int/lit8 p2, p2, 0x9

    .line 792
    invoke-virtual {p3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 793
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    const-string p3, "\""

    const-string p4, ""

    .line 794
    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 795
    invoke-static {p2}, Lde/telekom/epub/business/types/DocumentType;->fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 797
    invoke-virtual {p3}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object p3

    .line 798
    iget-object p4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p4

    invoke-virtual {p4}, Lde/telekom/epub/ui/views/TolinoWebView;->getUrl()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 799
    iget-object p4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p4, p1, p3, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p2, "application/octet-stream"

    .line 803
    invoke-virtual {p2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 804
    invoke-static {p1}, Lde/telekom/epub/business/types/DocumentType;->fromName(Ljava/lang/String;)Lde/telekom/epub/business/types/DocumentType;

    move-result-object p2

    if-eqz p2, :cond_3

    const-string p3, "/"

    .line 806
    invoke-virtual {p1, p3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    if-lez p3, :cond_3

    add-int/2addr p3, v0

    .line 808
    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 809
    invoke-virtual {p2}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object p2

    .line 810
    iget-object p4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p4

    invoke-virtual {p4}, Lde/telekom/epub/ui/views/TolinoWebView;->getUrl()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 811
    iget-object p4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p4, p1, p2, p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 815
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 816
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const p2, 0x7f0e0108

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method
