.class Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "CollectionsListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/CollectionsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewHolder"
.end annotation


# instance fields
.field checkBox:Landroid/widget/CheckBox;

.field finishedReadingMark:Landroid/view/View;

.field headline:Landroid/widget/TextView;

.field image:Landroid/widget/TextView;

.field subline:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$ViewHolder;-><init>()V

    return-void
.end method
