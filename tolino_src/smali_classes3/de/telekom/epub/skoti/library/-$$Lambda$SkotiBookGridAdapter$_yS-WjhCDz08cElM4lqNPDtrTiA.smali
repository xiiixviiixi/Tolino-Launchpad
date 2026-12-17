.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

.field public final synthetic f$1:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;->f$0:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;->f$0:Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;->f$1:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->lambda$initCoverImage$1$SkotiBookGridAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
