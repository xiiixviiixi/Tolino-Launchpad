.class Lde/telekom/epub/ui/controller/ControllerHighlights$3;
.super Ljava/lang/Object;
.source "ControllerHighlights.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/ControllerHighlights;->updatePersistedHighlight(Lde/telekom/epub/business/beans/BeanComment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/controller/ControllerHighlights;

.field final synthetic val$beanComment:Lde/telekom/epub/business/beans/BeanComment;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/ControllerHighlights;Lde/telekom/epub/business/beans/BeanComment;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->this$0:Lde/telekom/epub/ui/controller/ControllerHighlights;

    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->val$beanComment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 360
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->val$beanComment:Lde/telekom/epub/business/beans/BeanComment;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->updateComment(Lde/telekom/epub/business/beans/BeanComment;)I

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->this$0:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerHighlights;->access$000(Lde/telekom/epub/ui/controller/ControllerHighlights;)Lde/telekom/epub/ui/activities/BasicViewerActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->this$0:Lde/telekom/epub/ui/controller/ControllerHighlights;

    invoke-static {v1}, Lde/telekom/epub/ui/controller/ControllerHighlights;->access$100(Lde/telekom/epub/ui/controller/ControllerHighlights;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/controller/ControllerHighlights$3;->val$beanComment:Lde/telekom/epub/business/beans/BeanComment;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/controller/ControllerHighlights;->createCommentClippingText(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanComment;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->appendClippingTextToFile(Ljava/lang/String;)V

    return-void
.end method
