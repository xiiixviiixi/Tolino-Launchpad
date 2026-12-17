.class Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "FamilySharingBookGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

.field finishedReadingMark:Landroid/view/View;

.field firstText:Landroid/widget/TextView;

.field itemCounter:Landroid/widget/TextView;

.field readingProgressBar:Landroid/widget/ProgressBar;

.field secondText:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;-><init>()V

    return-void
.end method
