.class Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;
.super Ljava/lang/Object;
.source "TocListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/TocListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TocViewHolder"
.end annotation


# instance fields
.field chapterName:Lde/telekom/epub/ui/views/TelekomTextView;

.field currentChapterIndicator:Landroid/view/View;

.field elementSeparatorLine:Landroid/view/View;

.field location:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/TocListAdapter$1;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/TocListAdapter$TocViewHolder;-><init>()V

    return-void
.end method
