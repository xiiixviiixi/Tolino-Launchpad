.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UpdateDocumentFontSizeTask"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;)V
    .locals 0

    .line 3120
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V
    .locals 0

    .line 3120
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3124
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->access$7100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 3125
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->access$7100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->access$7202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;Lde/telekom/epub/ui/types/FontSizeCategory;)Lde/telekom/epub/ui/types/FontSizeCategory;

    return-void
.end method
