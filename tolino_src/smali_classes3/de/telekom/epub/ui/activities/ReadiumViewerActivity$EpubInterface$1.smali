.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->onLinkClickEvent(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

.field final synthetic val$navigationButtonDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

.field final synthetic val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V
    .locals 0

    .line 2402
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$navigationButtonDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2405
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$navigationButtonDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    if-ne v0, v1, :cond_0

    .line 2406
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showForwardToInternalLinkLocationButton(Ljava/lang/String;I)V

    goto :goto_0

    .line 2407
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$navigationButtonDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->BACK:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    if-ne v0, v1, :cond_1

    .line 2408
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->val$openPageRequest:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showBackToInternalLinkLocationButton(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method
