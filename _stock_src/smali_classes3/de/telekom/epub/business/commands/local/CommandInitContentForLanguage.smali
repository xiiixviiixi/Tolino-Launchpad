.class public Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;
.super Ljava/lang/Object;
.source "CommandInitContentForLanguage.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private final filesToImport:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final locale:Ljava/util/Locale;

.field private final manualOnly:Z

.field private final onlyUpgradeFiles:Z


# direct methods
.method public constructor <init>(Ljava/util/Locale;ZZ)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->locale:Ljava/util/Locale;

    .line 52
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->filesToImport:Ljava/util/List;

    .line 53
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->onlyUpgradeFiles:Z

    .line 54
    iput-boolean p3, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->manualOnly:Z

    return-void
.end method

.method private checkAndCopy(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 74
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "/system/media/preinstalled/"

    const-string v2, "/"

    const-string v3, "content"

    if-lez v0, :cond_0

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 78
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "help"

    .line 82
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 83
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getManualName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".epub"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 85
    :cond_1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v1, v3

    const-string p2, "check if files exists under: %s"

    .line 86
    invoke-static {p2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 89
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 90
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    .line 92
    :cond_2
    sget-object p2, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    .line 94
    :goto_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-array p2, v3, [Ljava/lang/Object;

    const-string v2, "file exists, trying to copy..."

    .line 95
    invoke-static {v2, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 96
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyFiles(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_3

    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "copy successful ... "

    .line 97
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_3
    return v3
.end method

.method private copyBytes(Ljava/io/File;Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "file copy is started..."

    .line 123
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 127
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 128
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v1, 0x400

    :try_start_2
    new-array v1, v1, [B

    .line 131
    :goto_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 132
    invoke-virtual {p1, v1, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 134
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->filesToImport:Ljava/util/List;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v0, 0x1

    .line 145
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 147
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 152
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_9

    :catch_1
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_2
    move-exception p2

    goto :goto_3

    :catch_3
    move-exception p2

    goto :goto_4

    :catchall_1
    move-exception p2

    move-object p1, v1

    :goto_2
    move-object v1, v2

    goto :goto_a

    :catch_4
    move-exception p2

    move-object p1, v1

    :goto_3
    move-object v1, v2

    goto :goto_5

    :catch_5
    move-exception p2

    move-object p1, v1

    :goto_4
    move-object v1, v2

    goto :goto_7

    :catchall_2
    move-exception p2

    move-object p1, v1

    goto :goto_a

    :catch_6
    move-exception p2

    move-object p1, v1

    :goto_5
    :try_start_5
    const-string v2, "error IOException"

    new-array v3, v0, [Ljava/lang/Object;

    .line 140
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v1, :cond_1

    .line 145
    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7

    goto :goto_6

    :catch_7
    move-exception p2

    .line 147
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_6
    if-eqz p1, :cond_3

    .line 152
    :try_start_7
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_9

    :catch_8
    move-exception p2

    move-object p1, v1

    :goto_7
    :try_start_8
    const-string v2, "error FileNotFoundException"

    new-array v3, v0, [Ljava/lang/Object;

    .line 137
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    invoke-virtual {p2}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v1, :cond_2

    .line 145
    :try_start_9
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_8

    :catch_9
    move-exception p2

    .line 147
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_8
    if-eqz p1, :cond_3

    .line 152
    :try_start_a
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1

    :cond_3
    :goto_9
    return v0

    :catchall_3
    move-exception p2

    :goto_a
    if-eqz v1, :cond_4

    .line 145
    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_a

    goto :goto_b

    :catch_a
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_4
    :goto_b
    if-eqz p1, :cond_5

    .line 152
    :try_start_c
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_b

    goto :goto_c

    :catch_b
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 157
    :cond_5
    :goto_c
    goto :goto_e

    :goto_d
    throw p2

    :goto_e
    goto :goto_d
.end method

.method private copyFiles(Ljava/io/File;Ljava/io/File;)Z
    .locals 8

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "copyFiles("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ") //sourceDirectory, targetDirectory"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 174
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    new-array v0, v1, [Ljava/lang/Object;

    const-string v3, "source is a directory"

    .line 175
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 176
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v3, "tagetDirectory not exists at the moment, create the folder..."

    .line 177
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 180
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 182
    array-length v0, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    aget-object v4, p1, v3

    .line 183
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v4, v5}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyFiles(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v1, 0x1

    goto/16 :goto_3

    .line 190
    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_5

    new-array v0, v1, [Ljava/lang/Object;

    const-string v3, "target file already exist..."

    .line 191
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v1, [Ljava/lang/Object;

    const-string v3, "get the md5\'s and compare each other"

    .line 192
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 193
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 194
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 195
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array p1, v1, [Ljava/lang/Object;

    const-string v0, "same md5s, don\'t copy the file!"

    .line 196
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 197
    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->isSameFileAreadyImported(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 198
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->filesToImport:Ljava/util/List;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "different md5\'s, must copy and reimport"

    .line 202
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->deleteOldContent(Ljava/lang/String;)V

    .line 204
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyBytes(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    move v1, p1

    goto :goto_3

    .line 208
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->onlyUpgradeFiles:Z

    if-eqz v0, :cond_7

    .line 209
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v3, "help"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    :cond_6
    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "upgrade only: source file not found in target folder, but only upgrade of existing files is wanted: Abort coping file."

    .line 221
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3

    .line 210
    :cond_7
    :goto_2
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v3, "demo"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 212
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ChecksumGenerator;->getMD5Checksum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->isSameFileAreadyImported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "target file not exist, but file with same md5 is already in library..."

    .line 214
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_8
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "target file not exist, begin with copy..."

    .line 218
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 219
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyBytes(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    :goto_3
    return v1
.end method

.method private copyPreinstalledContent(Ljava/lang/String;)Z
    .locals 3

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "copyPreinstalledContent("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->locale:Ljava/util/Locale;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 240
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->checkAndCopy(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 243
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->checkAndCopy(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    const-string v0, ""

    .line 247
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->checkAndCopy(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v2

    :cond_2
    new-array p1, v1, [Ljava/lang/Object;

    const-string v0, "copy failed ... "

    .line 250
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method private deleteOldContent(Ljava/lang/String;)V
    .locals 3

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "delete OldContent with Content Path: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 263
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableByContentPath(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    .line 264
    new-instance v0, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    const/4 p1, 0x1

    .line 266
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-array p1, p1, [Ljava/lang/Object;

    .line 271
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v1

    const-string v1, "BackendException during delete old Content: %s"

    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 272
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    new-array p1, p1, [Ljava/lang/Object;

    .line 268
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v1

    const-string v1, "BackendAuthorizedException during delete old Content: %s"

    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 269
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private importContent()Z
    .locals 6

    .line 317
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->filesToImport:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 318
    new-instance v3, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v3, v2, v5, v5, v4}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 321
    :try_start_0
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v2
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_0

    :goto_1
    const/4 v1, 0x0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 326
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_1

    :cond_1
    return v1
.end method

.method private isSameFileAreadyImported(Ljava/lang/String;)Z
    .locals 7

    const-string v0, "_id"

    .line 342
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    .line 348
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    const-string v5, "contentChecksum=?"

    const/4 v6, 0x0

    invoke-virtual {p1, v1, v5, v3, v6}, Lde/telekom/epub/persistence/db/DbHelper;->selectDeliverables([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 350
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1

    const-wide/16 v5, -0x1

    if-lez v1, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 351
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    goto :goto_0

    :cond_0
    move-wide v0, v5

    const/4 v2, 0x0

    .line 354
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    cmp-long p1, v0, v5

    if-eqz p1, :cond_1

    .line 356
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 357
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "purchaseDate"

    invoke-virtual {p1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 358
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v3

    invoke-virtual {v3, p1, v0, v1}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    :cond_1
    return v2
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public executeCommand()Ljava/lang/Boolean;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->locale:Ljava/util/Locale;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-array v3, v1, [Ljava/lang/Object;

    .line 285
    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    const-string v0, "Start init content for language: %s"

    invoke-static {v0, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 288
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->manualOnly:Z

    if-nez v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    const-string v3, "start with demo content..."

    .line 289
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "demo"

    .line 290
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyPreinstalledContent(Ljava/lang/String;)Z

    move-result v0

    and-int/2addr v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "start with help document..."

    .line 292
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v3, "help"

    .line 293
    invoke-direct {p0, v3}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyPreinstalledContent(Ljava/lang/String;)Z

    move-result v3

    and-int/2addr v0, v3

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "start import of content..."

    .line 294
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 295
    invoke-direct {p0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->importContent()Z

    move-result v3

    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "start with copying common preinstalled files"

    .line 296
    invoke-static {v5, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 299
    new-instance v4, Ljava/io/File;

    const-string v5, "/system/media/preinstalled/DCIM"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 300
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 301
    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_SLEEPSCREEN:Ljava/io/File;

    invoke-direct {p0, v4, v5}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->copyFiles(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    and-int/2addr v0, v4

    :cond_2
    and-int/2addr v0, v3

    new-array v1, v1, [Ljava/lang/Object;

    .line 304
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "Finished content initializing with result: %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 305
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/local/CommandInitContentForLanguage;->executeCommand()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
