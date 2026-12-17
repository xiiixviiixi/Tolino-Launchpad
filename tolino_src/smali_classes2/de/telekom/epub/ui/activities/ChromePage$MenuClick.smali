.class public final Lde/telekom/epub/ui/activities/ChromePage$MenuClick;
.super Ljava/lang/Object;
.source "ChromePage.java"

.implements Landroid/view/View$OnClickListener;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ChromePage$MenuClick;->activity:Landroid/app/Activity;

    return-void
.end method

# Show the stock library overflow menu right below the launcher app header.
.method public onClick(Landroid/view/View;)V
    .locals 5

    if-eqz p1, :done

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ChromePage$MenuClick;->activity:Landroid/app/Activity;
    if-eqz v0, :done

    instance-of v1, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    if-eqz v1, :done

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;
    if-eqz v0, :done

    # x = icon center x
    const/4 v1, 0x2
    new-array v2, v1, [I
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I
    move-result v3
    div-int/2addr v3, v1
    const/4 v4, 0x0
    aget v1, v2, v4
    add-int/2addr v1, v3

    # y = 0: the menu overlay starts below the app header
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->showMenu(II)V

    :done
    return-void
.end method
