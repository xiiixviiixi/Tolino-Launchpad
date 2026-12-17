.class Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl$1;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->onPressedOverflowMenuButtonRemoveFromCollection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 144
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 145
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl$1;->this$1:Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;

    const/4 p2, 0x6

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;->access$500(Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;I)V

    return-void
.end method
