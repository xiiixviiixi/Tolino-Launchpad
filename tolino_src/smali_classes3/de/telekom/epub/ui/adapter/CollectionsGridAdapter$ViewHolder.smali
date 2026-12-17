.class Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "CollectionsGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field coverStackFirst:Lde/telekom/epub/ui/views/GridCoverImageView;

.field coverStackFourth:Lde/telekom/epub/ui/views/GridCoverImageView;

.field coverStackSecond:Lde/telekom/epub/ui/views/GridCoverImageView;

.field coverStackThird:Lde/telekom/epub/ui/views/GridCoverImageView;

.field finishedReadingMark:Landroid/view/View;

.field numberOfDocumentsTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field selectionCheckBox:Lde/telekom/epub/ui/views/TelekomCheckBox;

.field titleTextView:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$1;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/CollectionsGridAdapter$ViewHolder;-><init>()V

    return-void
.end method
