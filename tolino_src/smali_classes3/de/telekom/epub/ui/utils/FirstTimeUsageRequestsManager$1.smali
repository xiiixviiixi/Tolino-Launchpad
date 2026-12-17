.class Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestsManager.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandGetCountriesFtu$CountriesRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->requestCountryOptions(Ljava/util/Locale;)V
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

    .line 146
    iput-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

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

    .line 151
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
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCountryFtu;",
            ">;)V"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$102(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;Ljava/util/List;)Ljava/util/List;

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 166
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v0, :cond_0

    .line 167
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanCountryFtu;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectCountry(Lde/telekom/epub/business/beans/BeanCountryFtu;)V

    return-void

    .line 169
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$100(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v0, :cond_2

    .line 170
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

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

    .line 171
    invoke-interface {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onMoreThanOneCountryOptionsAvailable()V

    goto :goto_0

    :cond_1
    return-void

    .line 176
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$1;->this$0:Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->access$000(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;

    .line 177
    new-instance v2, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Lde/telekom/epub/business/exceptions/BackendFirstTimeUsageException;-><init>(II)V

    invoke-interface {v1, v2}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;->onFtuFailed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    return-void
.end method
