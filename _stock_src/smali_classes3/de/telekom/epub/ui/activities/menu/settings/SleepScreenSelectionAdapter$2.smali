.class Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;
.super Ljava/lang/Object;
.source "SleepScreenSelectionAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->startImageAdd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/io/FilenameFilter;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 87
    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionAdapter;->notifyItemInserted(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
