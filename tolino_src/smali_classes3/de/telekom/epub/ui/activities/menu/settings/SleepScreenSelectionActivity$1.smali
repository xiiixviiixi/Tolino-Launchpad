.class Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$1;
.super Ljava/lang/Object;
.source "SleepScreenSelectionActivity.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    .line 38
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    const-string v4, "._"

    .line 39
    invoke-virtual {p2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method
