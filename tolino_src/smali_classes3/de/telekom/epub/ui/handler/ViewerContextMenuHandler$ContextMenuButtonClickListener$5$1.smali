.class Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5$1;
.super Ljava/lang/Object;
.source "ViewerContextMenuHandler.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->onPostExecute(Ljava/lang/Void;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5$1;->this$2:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackButtonPressed()V
    .locals 2

    .line 169
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5$1;->this$2:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->handleStatusbarIsShowing(Z)V

    return-void
.end method
