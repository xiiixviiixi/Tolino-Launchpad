.class public Lde/telekom/epub/business/http/LastModifiedTimestampManager;
.super Ljava/lang/Object;
.source "LastModifiedTimestampManager.java"


# static fields
.field private static final BOOKSHELF_REVISION:Ljava/lang/String; = "bookshelfRevision"

.field private static final DELTA_TIME:Ljava/lang/String; = "delta_time"

.field private static final INVENTORY:Ljava/lang/String; = "inventory"

.field private static final RESELLER_CONFIGURATION_TIMESTAMP:Ljava/lang/String; = "resellerConfiguration"

.field private static bookshelf_revision:Ljava/lang/String; = null

.field private static deltaTime:J = -0x1L

.field private static inventoryTimestamp:Ljava/lang/String;

.field private static resellerConfigurationTimestamp:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBookshelfRevision()Ljava/lang/String;
    .locals 3

    .line 77
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 78
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "bookshelfRevision"

    .line 79
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    .line 82
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    return-object v0
.end method

.method public static getDeltaTime()J
    .locals 5

    .line 67
    sget-wide v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->deltaTime:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 68
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide/16 v1, 0x0

    const-string v3, "delta_time"

    .line 69
    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->deltaTime:J

    .line 72
    :cond_0
    sget-wide v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->deltaTime:J

    return-wide v0
.end method

.method public static getInventoryTimestamp()Ljava/lang/String;
    .locals 3

    .line 43
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 44
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "inventory"

    .line 45
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    .line 48
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    return-object v0
.end method

.method public static getResellerConfigurationTimestamp()Ljava/lang/String;
    .locals 3

    .line 53
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 54
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "resellerConfiguration"

    .line 55
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    .line 58
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    return-object v0
.end method

.method private static persistKeyValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 86
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 87
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 88
    invoke-interface {v0, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 89
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static removeAllTimestamps()V
    .locals 2

    const/4 v0, 0x0

    .line 97
    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    .line 98
    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    .line 99
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 100
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "inventory"

    .line 101
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "resellerConfiguration"

    .line 102
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 103
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static resetBookshelfRevision()V
    .locals 2

    const/4 v0, 0x0

    .line 182
    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    .line 183
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 184
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bookshelfRevision"

    .line 185
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 186
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static resetResellerTimestamp()V
    .locals 2

    const/4 v0, 0x0

    .line 111
    sput-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    .line 112
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 113
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "resellerConfiguration"

    .line 114
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 115
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private static safeBooksheldRevisionInPrefs(Ljava/lang/String;)V
    .locals 2

    .line 171
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 172
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bookshelfRevision"

    .line 173
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 174
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static setBookshelfRevision(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 159
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    :cond_0
    sput-object p0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->bookshelf_revision:Ljava/lang/String;

    .line 161
    invoke-static {p0}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->safeBooksheldRevisionInPrefs(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static setDeltaTime(J)V
    .locals 3

    .line 195
    sget-wide v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->deltaTime:J

    cmp-long v2, v0, p0

    if-eqz v2, :cond_0

    .line 196
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 197
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "delta_time"

    .line 198
    invoke-interface {v0, v1, p0, p1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 199
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 201
    :cond_0
    sput-wide p0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->deltaTime:J

    return-void
.end method

.method public static setInventoryTimestamp(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 124
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 125
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "inventory"

    .line 127
    invoke-static {v0, p0}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->persistKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    sput-object p0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->inventoryTimestamp:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static setResellerConfigurationTimestamp(Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 140
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 141
    sget-object v0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "resellerConfiguration"

    .line 144
    invoke-static {v0, p0}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->persistKeyValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    sput-object p0, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resellerConfigurationTimestamp:Ljava/lang/String;

    :cond_1
    return-void
.end method
