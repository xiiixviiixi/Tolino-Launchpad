.class public interface abstract Lde/telekom/epub/ui/types/ApplicationUrlTypes;
.super Ljava/lang/Object;
.source "ApplicationUrlTypes.java"


# static fields
.field public static final BROWSER_USER_AGENT:Ljava/lang/String; = " BROWSER"

.field public static final OAUTH_USER_AGENT:Ljava/lang/String;

.field public static final SHOP_HEADER_ACCESS_TOKEN:Ljava/lang/String; = "X-Access-Token"

.field public static final SHOP_HEADER_FORCE_LOGIN:Ljava/lang/String; = "X-Force-Auth"

.field public static final SHOP_HEADER_VISUAL_AID_MODE:Ljava/lang/String; = "VIMS"

.field public static final SHOP_USER_AGENT:Ljava/lang/String; = " READER"

.field public static final URL_CLOSE_SHOP:Ljava/lang/String; = "epublishing://closeshop"

.field public static final URL_CLOSE_SHOP_SKOTI:Ljava/lang/String; = "epublishing://closeshop_skoti"

.field public static final URL_GET_PARAM_DELIVERABLE_ID:Ljava/lang/String; = "deliverableid"

.field public static final URL_GET_PARAM_EXTRACT_COVER_URL:Ljava/lang/String; = "extractcoverurl"

.field public static final URL_GET_PARAM_EXTRACT_DELIVERABLE_ID:Ljava/lang/String; = "extractdeliverableid"

.field public static final URL_GET_PARAM_EXTRACT_DOWNLOAD_URL:Ljava/lang/String; = "extractdownloadurl"

.field public static final URL_GET_PARAM_EXTRACT_PURCHASE_URL:Ljava/lang/String; = "extractpurchaseurl"

.field public static final URL_GET_PARAM_LOGIN_FAIL_URL:Ljava/lang/String; = "loginfailureurl"

.field public static final URL_GET_PARAM_OAUTH_KEY_CODE:Ljava/lang/String; = "code"

.field public static final URL_GET_PARAM_OAUTH_KEY_ERROR:Ljava/lang/String; = "error"

.field public static final URL_GET_PARAM_OAUTH_VALUE_ERROR_SERVER:Ljava/lang/String; = "server_error"

.field public static final URL_GET_PARAM_SEARCH_REQUEST:Ljava/lang/String; = "q"

.field public static final URL_GET_PARAM_TARGET_URL:Ljava/lang/String; = "targeturl"

.field public static final URL_HANDSHAKE_CANCEL:Ljava/lang/String; = "epublishing://handshakeCancel"

.field public static final URL_HANDSHAKE_LIB_JUMP:Ljava/lang/String; = "epublishing://handshakeFinish"

.field public static final URL_OAUTH_LOGIN_REDIRECT:Ljava/lang/String; = "epublishing://login"

.field public static final URL_OPEN_BOOK:Ljava/lang/String; = "epublishing://openbook"

.field public static final URL_OPEN_BOOK_SKOTI:Ljava/lang/String; = "epublishing://openbook_skoti"

.field public static final URL_OPEN_EXTRACT:Ljava/lang/String; = "epublishing://openextract"

.field public static final URL_OPEN_LIBRARY:Ljava/lang/String; = "epublishing://library"

.field public static final URL_OPEN_LIBRARY_SKOTI:Ljava/lang/String; = "epublishing://library_skoti"

.field public static final URL_OPEN_LOGIN:Ljava/lang/String; = "epublishing://requestauth"

.field public static final URL_OPEN_SEARCH:Ljava/lang/String; = "epublishing://search"

.field public static final URL_OPEN_SEARCH_RESULT:Ljava/lang/String; = "epublishing://opensearchresult"

.field public static final URL_PREFIX:Ljava/lang/String; = "epublishing://"

.field public static final URL_RESELLER_CHANGE_CANCEL:Ljava/lang/String; = "epublishing://resellerCancel"

.field public static final URL_RESELLER_CHANGE_FINISH_AND_RESET:Ljava/lang/String; = "epublishing://resellerChangeFinishFactoryReset"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " DT_EINK_10_NETRONIX DT_EINK_UPD_PP_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    return-void
.end method
