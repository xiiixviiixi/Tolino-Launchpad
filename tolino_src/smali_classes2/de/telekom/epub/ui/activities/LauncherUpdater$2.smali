.class Lde/telekom/epub/ui/activities/LauncherUpdater$2;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater;->startCheck(Landroid/app/Activity;ZLandroid/content/SharedPreferences;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$current:Ljava/lang/String;

.field final synthetic val$manual:Z

.field final synthetic val$prefs:Landroid/content/SharedPreferences;

.field final synthetic val$progress:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/ProgressDialog;Landroid/content/SharedPreferences;ZLandroid/app/Activity;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$current:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$progress:Landroid/app/ProgressDialog;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$prefs:Landroid/content/SharedPreferences;

    iput-boolean p4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$manual:Z

    iput-object p5, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 202
    const-string v0, "TOLINO_UPDATE"

    const-string v1, ""

    .line 203
    nop

    .line 204
    nop

    .line 206
    const/4 v2, 0x0

    :try_start_7
    const-string v3, "https://api.github.com/repos/xiiixviiixi/Tolino-Launchpad/releases/latest"

    const-wide/32 v4, 0x80000

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->fetchText(Ljava/lang/String;J)Ljava/lang/String;
    invoke-static {v3, v4, v5}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$000(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v3

    .line 207
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 208
    const-string v3, "tag_name"

    invoke-virtual {v4, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_af

    .line 209
    :try_start_1f
    const-string v5, "assets"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 210
    nop

    .line 211
    if-eqz v4, :cond_68

    .line 212
    const/4 v5, 0x0

    move-object v6, v2

    :goto_2a
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_66

    .line 213
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 214
    if-nez v7, :cond_37

    .line 215
    goto :goto_63

    .line 217
    :cond_37
    const-string v8, "name"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 218
    const-string v9, "browser_download_url"

    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 219
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_4a

    .line 220
    goto :goto_63

    .line 222
    :cond_4a
    const-string v9, "TolinoLaunchpad.apk"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_54

    .line 223
    nop

    .line 224
    goto :goto_6a

    .line 226
    :cond_54
    if-nez v6, :cond_63

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".apk"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_60
    .catchall {:try_start_1f .. :try_end_60} :catchall_ab

    if-eqz v8, :cond_63

    .line 227
    move-object v6, v7

    .line 212
    :cond_63
    :goto_63
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_66
    move-object v7, v2

    goto :goto_6a

    .line 211
    :cond_68
    move-object v6, v2

    move-object v7, v6

    .line 231
    :goto_6a
    if-nez v7, :cond_6d

    .line 232
    goto :goto_6e

    .line 231
    :cond_6d
    move-object v6, v7

    .line 234
    :goto_6e
    :try_start_6e
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_a1

    .line 237
    if-eqz v6, :cond_99

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "check current="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$2;->val$current:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " latest="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    goto :goto_d8

    .line 238
    :cond_99
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Missing APK asset"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 235
    :cond_a1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Missing tag_name"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_a9
    .catchall {:try_start_6e .. :try_end_a9} :catchall_a9

    .line 241
    :catchall_a9
    move-exception v1

    goto :goto_ad

    :catchall_ab
    move-exception v1

    move-object v6, v2

    :goto_ad
    move-object v2, v3

    goto :goto_b1

    :catchall_af
    move-exception v1

    move-object v6, v2

    .line 242
    :goto_b1
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_bc

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_c0

    :cond_bc
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 243
    :goto_c0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "check failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v2

    move-object v2, v1

    .line 245
    :goto_d8
    nop

    .line 246
    nop

    .line 247
    nop

    .line 248
    # getter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/LauncherUpdater$2$1;

    invoke-direct {v1, p0, v2, v3, v6}, Lde/telekom/epub/ui/activities/LauncherUpdater$2$1;-><init>(Lde/telekom/epub/ui/activities/LauncherUpdater$2;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 289
    return-void
.end method
