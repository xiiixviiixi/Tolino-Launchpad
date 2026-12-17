.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->onPressedButtonContextMenuDelete(Lde/telekom/epub/business/beans/BeanCollections;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;

.field final synthetic val$collection:Lde/telekom/epub/business/beans/BeanCollections;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;Lde/telekom/epub/business/beans/BeanCollections;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;->val$collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 202
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 203
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl$1;->val$collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;->access$600(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;Lde/telekom/epub/business/beans/BeanCollections;)V

    return-void
.end method
