.class public Lde/telekom/epub/pagebuttons/functionality/EmulatePowerButtonPressFunctionality;
.super Ljava/lang/Object;
.source "EmulatePowerButtonPressFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# instance fields
.field context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/EmulatePowerButtonPressFunctionality;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/16 v0, 0x9

    return v0
.end method

.method public run()V
    .locals 2

    .line 42
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "input keyevent 26"

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 46
    :goto_0
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method
