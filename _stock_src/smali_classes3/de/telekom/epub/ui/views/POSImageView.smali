.class public Lde/telekom/epub/ui/views/POSImageView;
.super Landroid/widget/ImageView;
.source "POSImageView.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private refreshEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const-class v0, Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/POSImageView;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/POSImageView;->refreshEnabled:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/POSImageView;->refreshEnabled:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 14
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/POSImageView;->refreshEnabled:Z

    return-void
.end method


# virtual methods
.method public invalidate()V
    .locals 1

    .line 41
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/POSImageView;->refreshEnabled:Z

    if-nez v0, :cond_0

    .line 42
    invoke-super {p0}, Landroid/widget/ImageView;->invalidate()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 45
    invoke-static {p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    :goto_0
    return-void
.end method

.method public setRefreshEnabled(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/POSImageView;->refreshEnabled:Z

    return-void
.end method
