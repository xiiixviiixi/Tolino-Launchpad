.class Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForAuthors$OverflowMenuButtonListenerAuthors;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OverflowMenuButtonListenerAuthorsImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/ui/activities/AuthorsActivity$1;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V

    return-void
.end method

.method private onPressedOverflowMenuButton(I)V
    .locals 1

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AuthorsActivity;->switchToSelectionMode(I)V

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->enableSelectMode(I)V

    return-void
.end method


# virtual methods
.method public onPressedOverflowMenuButtonDownloadAll()V
    .locals 1

    const/4 v0, 0x1

    .line 107
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method

.method public onPressedOverflowMenuButtonUploadAll()V
    .locals 1

    const/4 v0, 0x2

    .line 112
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity$OverflowMenuButtonListenerAuthorsImpl;->onPressedOverflowMenuButton(I)V

    return-void
.end method
