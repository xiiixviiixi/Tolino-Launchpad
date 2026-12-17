.class public Lde/telekom/epub/ui/utils/AppItemUtils;
.super Ljava/lang/Object;
.source "AppItemUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/utils/AppItemUtils$AppItemFactory;,
        Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static appNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 228
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->appNameMap:Ljava/util/Map;

    const-string v1, "de.telekom.android.epg"

    const-string v2, "Programm Manager"

    .line 231
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    sget-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->appNameMap:Ljava/util/Map;

    const-string v1, "de.telekom.test"

    const-string v2, "Test"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    sget-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->appNameMap:Ljava/util/Map;

    const-string v1, "com.telekom.wetterinfo"

    const-string v2, "Wetter.info"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    const-class v0, Lde/telekom/epub/ui/utils/AppItemUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->appNameMap:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/ui/utils/AppItemUtils;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
