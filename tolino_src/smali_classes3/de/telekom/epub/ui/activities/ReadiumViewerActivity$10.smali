.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->openBook([B[B)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 763
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadJS(Ljava/lang/String;)V
    .locals 2

    .line 766
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10$1;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
