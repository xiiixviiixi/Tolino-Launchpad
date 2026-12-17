.class Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$4;
.super Ljava/lang/Object;
.source "ViewerContextMenuHandler.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$4;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onText(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 108
    invoke-static {}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Text:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$4;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iput-object p1, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->strSelectedText:Ljava/lang/String;

    :cond_0
    return-void
.end method
