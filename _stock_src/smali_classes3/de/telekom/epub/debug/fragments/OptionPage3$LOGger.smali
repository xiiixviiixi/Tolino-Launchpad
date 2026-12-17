.class Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;
.super Ljava/lang/Object;
.source "OptionPage3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "LOGger"
.end annotation


# static fields
.field private static logFolder:Ljava/io/File;

.field private static logRunnin:Z

.field static process:Ljava/lang/Process;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 244
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/LOGger"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    const/4 v0, 0x0

    .line 246
    sput-boolean v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logRunnin:Z

    const/4 v0, 0x0

    .line 247
    sput-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->process:Ljava/lang/Process;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static endLog()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    sget-boolean v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logRunnin:Z

    if-eqz v0, :cond_0

    const-string v0, "LOGger"

    const-string v1, "ending Log"

    .line 262
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    const/4 v0, 0x0

    .line 264
    sput-boolean v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logRunnin:Z

    :cond_0
    return-void
.end method

.method static getNewestLogPath()Ljava/lang/String;
    .locals 10

    .line 269
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 270
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 272
    :cond_0
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    .line 273
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 275
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    if-nez v2, :cond_1

    goto :goto_1

    .line 278
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-gez v9, :cond_2

    :goto_1
    move-object v2, v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 282
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    return-object v2
.end method

.method static startLog(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    sget-boolean v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logRunnin:Z

    if-nez v0, :cond_1

    .line 251
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 252
    sget-object v0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 254
    :cond_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "logcat -v time -f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logFolder:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".txt"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->process:Ljava/lang/Process;

    const-string p0, "LOGger"

    const-string v0, "started Log"

    .line 255
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 256
    sput-boolean p0, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->logRunnin:Z

    :cond_1
    return-void
.end method
