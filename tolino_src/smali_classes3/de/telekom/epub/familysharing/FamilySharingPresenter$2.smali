.class Lde/telekom/epub/familysharing/FamilySharingPresenter$2;
.super Ljava/lang/Object;
.source "FamilySharingPresenter.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingPresenter;->getCoverImage(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingPresenter$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageLoaded()V
    .locals 0

    return-void
.end method

.method public onImageLoadingFailed()V
    .locals 0

    return-void
.end method
