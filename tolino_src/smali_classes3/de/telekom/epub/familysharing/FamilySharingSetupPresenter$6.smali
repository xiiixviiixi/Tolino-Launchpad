.class Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;
.super Ljava/lang/Object;
.source "FamilySharingSetupPresenter.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration$GetResellerConfigurationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->lambda$handleSelectedResellerId$8(JLjava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private oAuthUrlAuthorization:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setOAuthParams(Ljava/lang/String;)V
    .locals 3

    .line 286
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "config"

    .line 287
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "URL_OAUTH_AUTHORIZATION"

    .line 288
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    .line 289
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    const-string v2, "URL_OAUTH_ACCESSTOKEN"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$502(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    const-string v2, "OAUTH_SCOPE_FAMILY"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$602(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;

    .line 291
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    const-string v2, "OAUTH_CLIENT_ID"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$702(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "URL_OAUTH_ACCESSTOKEN_FAMILY"

    .line 293
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 294
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 295
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v1, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$502(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;Ljava/lang/String;)Ljava/lang/String;

    .line 297
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$700(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "client_id"

    .line 298
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$700(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 300
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$600(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "scope"

    .line 301
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$600(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 303
    :cond_2
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->oAuthUrlAuthorization:Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 306
    :catch_0
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Error while parsing reseller configuration"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onResellerConfiguration(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    .line 277
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    new-instance v0, Ljava/lang/Error;

    const-string v1, "Reseller configuration null"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    return-void

    .line 280
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->setOAuthParams(Ljava/lang/String;)V

    .line 281
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;)Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter$6;->oAuthUrlAuthorization:Ljava/lang/String;

    invoke-interface {p1, v0}, Lde/telekom/epub/familysharing/IFamilySharingSetupActivity;->startAuthorizationActivity(Ljava/lang/String;)V

    return-void
.end method
