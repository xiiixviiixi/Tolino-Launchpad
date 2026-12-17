.class Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestsManager.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandGetResellersFtu$ResellerRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestResellerOptions(Lde/telekom/epub/business/beans/BeanCountryFtu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 227
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 228
    invoke-interface {v1, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuFailed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCallFinished()V
    .locals 0

    return-void
.end method

.method public onRequestFinished(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanResellerFtu;",
            ">;)V"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$202(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;Ljava/util/List;)Ljava/util/List;

    .line 242
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 243
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 244
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result p1

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectReseller(II)V

    return-void

    .line 247
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$200(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v0, :cond_2

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 249
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onMoreThanOneResellerOptionsAvailable()V

    goto :goto_0

    :cond_1
    return-void

    .line 254
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$3;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 255
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v2}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuFailed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    return-void
.end method
