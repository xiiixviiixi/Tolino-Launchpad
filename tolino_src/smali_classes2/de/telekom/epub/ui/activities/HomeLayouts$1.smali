.class Lde/telekom/epub/ui/activities/HomeLayouts$1;
.super Ljava/lang/Object;
.source "HomeLayouts.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeLayouts;->openAction(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$b:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 142
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/HomeLayouts$1;->val$b:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeLayouts$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeLayouts$1;->val$b:Lde/telekom/epub/business/beans/BeanDeliverable;

    # invokes: Lde/telekom/epub/ui/activities/HomeLayouts;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeLayouts;->access$000(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 145
    return-void
.end method
