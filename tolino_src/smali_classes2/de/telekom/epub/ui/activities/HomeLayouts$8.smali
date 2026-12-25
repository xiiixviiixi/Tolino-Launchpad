.class Lde/telekom/epub/ui/activities/HomeLayouts$8;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->bindZen(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$hero:Lde/telekom/epub/ui/activities/HomeLayouts$Item;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lde/telekom/epub/ui/activities/HomeLayouts$Item;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 601
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$8;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeLayouts$8;->val$hero:Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 603
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$8;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$8;->val$hero:Lde/telekom/epub/ui/activities/HomeLayouts$Item;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeLayouts$Item;->book:Lde/telekom/epub/business/beans/BeanDeliverable;

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$000(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 604
    return-void
.end method
