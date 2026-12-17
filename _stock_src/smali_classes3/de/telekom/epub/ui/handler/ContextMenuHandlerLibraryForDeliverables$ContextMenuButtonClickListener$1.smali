.class Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;
.super Ljava/lang/Object;
.source "ContextMenuHandlerLibraryForDeliverables.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->onPressedReturnButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 188
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 190
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 191
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 195
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 197
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$1500(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-static {p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;->onPressedButtonContextMenuReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
