.class public final Lde/telekom/epub/ui/activities/FilesPage$Sort;
.super Ljava/lang/Object;
.source "FilesPage.java"

.implements Ljava/util/Comparator;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 7

    check-cast p1, Ljava/io/File;
    check-cast p2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    move-result v0
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-eq v0, v1, :same_type
    if-nez v0, :folder_first
    const/4 v0, 0x1
    return v0

    :folder_first
    const/4 v0, -0x1
    return v0

    :same_type
    sget v0, Lde/telekom/epub/ui/activities/FilesPage;->sortMode:I
    const/4 v1, 0x1
    if-ne v0, v1, :not_size
    invoke-virtual {p1}, Ljava/io/File;->length()J
    move-result-wide v2
    invoke-virtual {p2}, Ljava/io/File;->length()J
    move-result-wide v4
    cmp-long v0, v2, v4
    if-gtz v0, :size_lt
    const/4 v0, -0x1
    return v0

    :size_lt
    if-gez v0, :size_one
    goto :by_name

    :size_one
    const/4 v0, 0x1
    return v0

    :not_size
    const/4 v1, 0x2
    if-ne v0, v1, :by_name
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J
    move-result-wide v2
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J
    move-result-wide v4
    cmp-long v0, v2, v4
    if-gtz v0, :date_lt
    const/4 v0, -0x1
    return v0

    :date_lt
    if-gez v0, :date_one
    goto :by_name

    :date_one
    const/4 v0, 0x1
    return v0

    :by_name
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v3
    if-nez v2, :name_one_ok
    const-string v2, ""

    :name_one_ok
    if-nez v3, :name_two_ok
    const-string v3, ""

    :name_two_ok
    invoke-virtual {v2, v3}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I
    move-result v0
    return v0
.end method
