.class public final Lde/telekom/epub/ui/activities/ChromePage$Attach;
.super Ljava/lang/Object;
.source "ChromePage.java"

.implements Ljava/lang/Runnable;

.field private final act:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ChromePage$Attach;->act:Landroid/app/Activity;
    return-void
.end method

.method public run()V
    .locals 4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ChromePage$Attach;->act:Landroid/app/Activity;
    if-eqz v0, :done

    :try_start
    invoke-static {v0}, Lde/telekom/epub/ui/activities/ChromePage;->attach(Landroid/app/Activity;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    goto :done

    :catch
    move-exception v1
    const-string v2, "TOLINO_CRASH"
    const-string v3, "ChromePage.attach"
    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :done
    return-void
.end method
