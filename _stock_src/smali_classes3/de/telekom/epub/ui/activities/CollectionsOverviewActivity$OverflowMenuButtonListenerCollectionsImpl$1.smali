.class Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl$1;
.super Ljava/lang/Object;
.source "CollectionsOverviewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->onPressedOverflowMenuButtonDeleteCollections()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 130
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 131
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;

    const/4 p2, 0x3

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;->access$500(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;I)V

    return-void
.end method
