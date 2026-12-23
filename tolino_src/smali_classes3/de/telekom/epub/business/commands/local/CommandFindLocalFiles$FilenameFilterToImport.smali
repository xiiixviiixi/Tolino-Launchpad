.class Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;
.super Ljava/lang/Object;
.source "CommandFindLocalFiles.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FilenameFilterToImport"
.end annotation


# instance fields
.field fileSuffixes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field importRecursive:Z

.field final synthetic this$0:Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;Z)V
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->this$0:Lde/telekom/epub/business/commands/local/CommandFindLocalFiles;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-boolean p2, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->importRecursive:Z

    .line 71
    invoke-static {}, Lde/telekom/epub/business/types/DocumentType;->supportedTypes()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->fileSuffixes:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    .line 78
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    # Never import anything from the Manga root (manga module owns it).
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string p1, "/storage/sdcard1/manga"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :manga_ok

    const/4 v2, 0x0

    return v2

    :manga_ok
    const-string p1, "/sdcard/manga"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :manga_ok2

    const/4 v2, 0x0

    return v2

    :manga_ok2
    const-string p1, "/storage/emulated/0/manga"

    invoke-virtual {v1, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :manga_ok3

    const/4 v2, 0x0

    return v2

    :manga_ok3
    .line 79
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    const-string v1, "."

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    .line 80
    iget-boolean p1, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->importRecursive:Z

    if-eqz p1, :cond_0

    .line 81
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "$"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_0
    :goto_0
    const/4 v2, 0x0

    goto :goto_1

    .line 89
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->fileSuffixes:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 92
    :cond_2
    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    .line 95
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/business/commands/local/CommandFindLocalFiles$FilenameFilterToImport;->fileSuffixes:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 96
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_5
    :goto_1
    return v2
.end method
