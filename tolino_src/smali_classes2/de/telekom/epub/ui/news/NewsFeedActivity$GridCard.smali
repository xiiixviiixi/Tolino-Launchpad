.class final Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GridCard"
.end annotation


# instance fields
.field card:Landroid/view/View;

.field headline:Landroid/widget/TextView;

.field image:Landroid/widget/ImageView;

.field meta:Landroid/widget/TextView;

.field placeholder:Landroid/widget/TextView;

.field summary:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity$1;)V
    .registers 2

    .line 113
    invoke-direct {p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$GridCard;-><init>()V

    return-void
.end method
