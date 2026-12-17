.class public Lde/telekom/epub/business/http/MergeConflictManager;
.super Ljava/lang/Object;
.source "MergeConflictManager.java"


# static fields
.field private static final CONFLICT_VALID:Ljava/lang/String; = "conflictValid"

.field private static final CURRENT_PAGE:Ljava/lang/String; = "currentPage"

.field private static final ID:Ljava/lang/String; = "id"

.field private static final MODIFIED:Ljava/lang/String; = "modified"

.field private static final PAGE_COUNT:Ljava/lang/String; = "pageCount"

.field private static final POSITION:Ljava/lang/String; = "position"

.field private static final PROGRESS:Ljava/lang/String; = "progress"

.field private static final REVISION:Ljava/lang/String; = "revision"

.field private static final SYNC_AGAIN:Ljava/lang/String; = "syncAgain"

.field private static conflictValid:Ljava/lang/Boolean; = null

.field private static currentPage:I = -0x1

.field private static id:J = -0x1L

.field private static modified:J = -0x1L

.field private static pageCount:I = -0x1

.field private static position:Ljava/lang/String; = null

.field private static progress:F = -1.0f

.field private static revision:Ljava/lang/String;

.field private static syncAgain:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentPage()I
    .locals 3

    .line 143
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 144
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "currentPage"

    .line 145
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    .line 147
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    return v0
.end method

.method public static getId()J
    .locals 5

    .line 93
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 94
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "id"

    .line 95
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    .line 97
    :cond_0
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    return-wide v0
.end method

.method public static getModified()J
    .locals 5

    .line 118
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 119
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "modified"

    .line 120
    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    .line 122
    :cond_0
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    return-wide v0
.end method

.method public static getPageCount()I
    .locals 3

    .line 168
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 169
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "pageCount"

    .line 170
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    .line 172
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    return v0
.end method

.method public static getPosition()Ljava/lang/String;
    .locals 3

    .line 67
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 68
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "position"

    .line 69
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    .line 72
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    return-object v0
.end method

.method public static getProgress()F
    .locals 3

    .line 193
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 194
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "progress"

    .line 195
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    .line 197
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    return v0
.end method

.method public static getRevision()Ljava/lang/String;
    .locals 3

    .line 41
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 42
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "revision"

    .line 43
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    .line 46
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    return-object v0
.end method

.method public static getSyncAgain()Z
    .locals 3

    .line 240
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 241
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string/jumbo v2, "syncAgain"

    .line 242
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    .line 244
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static isConflictValid()Z
    .locals 3

    .line 218
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 219
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "conflictValid"

    .line 220
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    .line 222
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static setConflictValid(Z)V
    .locals 2

    .line 227
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 228
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    .line 230
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p0, :cond_1

    .line 231
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->conflictValid:Ljava/lang/Boolean;

    .line 232
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 233
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "conflictValid"

    .line 234
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 235
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setCurrentPage(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    .line 153
    sget v1, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    if-ne v1, v0, :cond_0

    .line 154
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    .line 156
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    if-eq v0, p0, :cond_1

    .line 157
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    .line 158
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 159
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 160
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->currentPage:I

    const-string v1, "currentPage"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 161
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setId(J)V
    .locals 5

    const-wide/16 v0, -0x1

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    .line 103
    sget-wide v2, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    .line 104
    sput-wide p0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    .line 106
    :cond_0
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    cmp-long v2, v0, p0

    if-eqz v2, :cond_1

    .line 107
    sput-wide p0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    .line 108
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 109
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 110
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->id:J

    const-string p1, "id"

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 111
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setModified(J)V
    .locals 5

    const-wide/16 v0, -0x1

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    .line 128
    sget-wide v2, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    .line 129
    sput-wide p0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    .line 131
    :cond_0
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    cmp-long v2, v0, p0

    if-eqz v2, :cond_1

    .line 132
    sput-wide p0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    .line 133
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 134
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 135
    sget-wide v0, Lde/telekom/epub/business/http/MergeConflictManager;->modified:J

    const-string p1, "modified"

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 136
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setPageCount(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p0, v0, :cond_1

    .line 178
    sget v1, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    if-ne v1, v0, :cond_0

    .line 179
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    .line 181
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    if-eq v0, p0, :cond_1

    .line 182
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    .line 183
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 184
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 185
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->pageCount:I

    const-string v1, "pageCount"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 186
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setPosition(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 77
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 79
    sput-object p0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    .line 81
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 82
    sput-object p0, Lde/telekom/epub/business/http/MergeConflictManager;->position:Ljava/lang/String;

    .line 83
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 84
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "position"

    .line 85
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 86
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setProgress(F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_1

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_1

    .line 203
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 204
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    .line 206
    :cond_0
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    cmpl-float v0, v0, p0

    if-eqz v0, :cond_1

    .line 207
    sput p0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    .line 208
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0

    .line 209
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 210
    sget v0, Lde/telekom/epub/business/http/MergeConflictManager;->progress:F

    const-string v1, "progress"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 211
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setRevision(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 52
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 53
    sput-object p0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    .line 55
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 56
    sput-object p0, Lde/telekom/epub/business/http/MergeConflictManager;->revision:Ljava/lang/String;

    .line 57
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 58
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "revision"

    .line 59
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 60
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method

.method public static setSyncAgain(Z)V
    .locals 2

    .line 249
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 250
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    .line 252
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p0, :cond_1

    .line 253
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/MergeConflictManager;->syncAgain:Ljava/lang/Boolean;

    .line 254
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 255
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "syncAgain"

    .line 256
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 257
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method
