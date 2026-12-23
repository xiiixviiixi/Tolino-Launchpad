.class Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

.field final synthetic val$fError:Ljava/lang/String;

.field final synthetic val$fLatest:Ljava/lang/String;

.field final synthetic val$fUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LauncherUpdater$1;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fError:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fLatest:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 217
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_d

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 221
    :cond_d
    goto :goto_f

    .line 220
    :catchall_e
    move-exception v0

    .line 222
    :goto_f
    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$102(Z)Z

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 224
    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 225
    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    if-nez v4, :cond_28

    const-string v4, ""

    goto :goto_2c

    :cond_28
    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    :goto_2c
    const-string v5, "last_version"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 226
    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fError:Ljava/lang/String;

    const-string v5, "last_check"

    if-eqz v4, :cond_88

    .line 227
    const-wide/32 v6, 0x5265c00

    sub-long/2addr v1, v6

    const-wide/32 v6, 0x1b7740

    add-long/2addr v1, v6

    invoke-interface {v3, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 228
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 229
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$manual:Z

    if-eqz v1, :cond_87

    .line 230
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    new-array v3, v0, [Ljava/lang/Object;

    .line 231
    const-string v4, "menu_activity_update_button_text"

    const-string v5, "Check for updates"

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v4, v5, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    new-array v0, v0, [Ljava/lang/Object;

    .line 233
    const-string v5, "launcher_update_error"

    const-string v6, "Could not check for updates. Check your connection and try again."

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v4, v5, v6, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fError:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 230
    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    :cond_87
    return-void

    .line 239
    :cond_88
    invoke-interface {v3, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 240
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 241
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fLatest:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->stripV(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$400(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 242
    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$500(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_a1

    const/4 v2, 0x1

    goto :goto_a2

    :cond_a1
    const/4 v2, 0x0

    .line 243
    :goto_a2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "result current="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " remote="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " newer="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "TOLINO_UPDATE"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    if-eqz v2, :cond_e2

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->val$fUrl:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$600(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_111

    .line 246
    :cond_e2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$manual:Z

    if-eqz v1, :cond_111

    .line 247
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    new-array v4, v0, [Ljava/lang/Object;

    .line 248
    const-string v5, "launcher_update_up_to_date_title"

    const-string v6, "Up to date"

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v5, v6, v4}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$activity:Landroid/app/Activity;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$1$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$1;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/LauncherUpdater$1;->val$current:Ljava/lang/String;

    aput-object v5, v3, v0

    .line 249
    const-string v0, "launcher_update_up_to_date"

    const-string v5, "You have the newest version (%1$s)."

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v4, v0, v5, v3}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 247
    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    :cond_111
    :goto_111
    return-void
.end method
