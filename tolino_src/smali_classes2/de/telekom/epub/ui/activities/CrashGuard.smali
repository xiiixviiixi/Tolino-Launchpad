.class public Lde/telekom/epub/ui/activities/CrashGuard;
.super Ljava/lang/Object;
.source "CrashGuard.java"
.implements Ljava/lang/Thread$UncaughtExceptionHandler;

.field private static appContext:Landroid/content/Context;
.field private static installed:Z

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :done

    sget-boolean v0, Lde/telekom/epub/ui/activities/CrashGuard;->installed:Z
    if-nez v0, :done

    const/4 v0, 0x1
    sput-boolean v0, Lde/telekom/epub/ui/activities/CrashGuard;->installed:Z

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :use_app
    move-object v0, p0
    :use_app
    sput-object v0, Lde/telekom/epub/ui/activities/CrashGuard;->appContext:Landroid/content/Context;

    # Cancel a restart alarm left by an earlier recovery.
    invoke-static {v0}, Lde/telekom/epub/ui/activities/CrashGuard;->restartIntent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :cancel_done
    const/16 v2, 0x4d2
    const/high16 v3, 0x20000000
    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v1
    if-eqz v1, :cancel_done
    const-string v2, "alarm"
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/AlarmManager;
    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    invoke-virtual {v1}, Landroid/app/PendingIntent;->cancel()V

    :cancel_done
    new-instance v0, Lde/telekom/epub/ui/activities/CrashGuard;
    invoke-direct {v0}, Lde/telekom/epub/ui/activities/CrashGuard;-><init>()V
    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :done
    return-void
.end method

.method private static restartIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    if-eqz p0, :null_intent

    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :fallback_pkg
    goto :have_pkg

    :fallback_pkg
    const-string v1, "com.tsswco.tolinolauncher"

    :have_pkg
    const-string v2, "de.telekom.epub.ui.activities.HomeActivity"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const v1, 0x10208000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    move-result-object v0
    return-object v0

    :null_intent
    const/4 v0, 0x0
    return-object v0
.end method

.method public static showRecoveryIfNeeded(Landroid/app/Activity;)V
    .locals 5

    if-eqz p0, :done

    const-string v0, "tolino_guard"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0

    const-string v1, "pending_message"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :done

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
    const-string v3, "pending_message"
    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;
    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Launcher recovered"
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "OK"
    const/4 v3, 0x0
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    goto :done

    :catch_0
    move-exception v0
    const/4 v2, 0x1
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method

.method private static restartLauncher()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/CrashGuard;->appContext:Landroid/content/Context;
    if-eqz v0, :done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CrashGuard;->restartIntent(Landroid/content/Context;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :done

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :done
    return-void
.end method

.method private static runMainLoop()V
    .locals 3

    :again
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    move-exception v0
    const-string v1, "TOLINO_GUARD"
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    invoke-static {}, Lde/telekom/epub/ui/activities/CrashGuard;->restartLauncher()V
    goto :again
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 8

    const-string v0, "TOLINO_CRASH"
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    if-eqz v0, :background
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;
    move-result-object v0
    if-ne p1, v0, :background

    const-string v0, "TOLINO_GUARD"
    const-string v1, "recovering from main thread error"
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lde/telekom/epub/ui/activities/CrashGuard;->appContext:Landroid/content/Context;
    if-eqz v0, :no_ctx

    const-string v1, "tolino_guard"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "pending_message"
    const-string v2, "The launcher hit an error and restarted safely."
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :no_ctx

    invoke-static {}, Lde/telekom/epub/ui/activities/CrashGuard;->restartLauncher()V

    # Re-enter the main looper so the process stays alive.
    invoke-static {}, Lde/telekom/epub/ui/activities/CrashGuard;->runMainLoop()V
    return-void

    :background
    const-string v0, "TOLINO_GUARD"
    const-string v1, "background error contained"
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
