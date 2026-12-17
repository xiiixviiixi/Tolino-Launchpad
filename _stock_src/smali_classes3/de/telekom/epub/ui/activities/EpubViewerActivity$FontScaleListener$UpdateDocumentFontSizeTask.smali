.class Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateDocumentFontSizeTask"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;)V
    .locals 0

    .line 820
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 820
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 824
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->access$1900(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 825
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->access$1900(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->access$2002(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;Lde/telekom/epub/ui/types/FontSizeCategory;)Lde/telekom/epub/ui/types/FontSizeCategory;

    return-void
.end method
