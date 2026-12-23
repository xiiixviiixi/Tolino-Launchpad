.class public final Lde/telekom/epub/ui/activities/FilesPage$Click;
.super Ljava/lang/Object;
.source "FilesPage.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    if-eqz p1, :done

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    const-string v1, "home_activity_notes_back"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_up
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->goUp()V
    return-void

    :not_up
    const-string v1, "files_select"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_select
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->toggleSelect()V
    return-void

    :not_select
    const-string v1, "files_action_cancel"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_cancel_sel
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->toggleSelect()V
    return-void

    :not_cancel_sel
    const-string v1, "files_view"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_view
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->showViewDialog()V
    return-void

    :not_view
    const-string v1, "files_action_copy"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_copy
    const/4 v1, 0x1
    invoke-static {v1}, Lde/telekom/epub/ui/activities/FilesPage;->beginTransfer(I)V
    return-void

    :not_copy
    const-string v1, "files_action_move"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_move
    const/4 v1, 0x2
    invoke-static {v1}, Lde/telekom/epub/ui/activities/FilesPage;->beginTransfer(I)V
    return-void

    :not_move
    const-string v1, "files_action_delete"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_delete
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->confirmDeleteSelected()V
    return-void

    :not_delete
    const-string v1, "files_paste_here"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_paste
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->pasteHere()V
    return-void

    :not_paste
    const-string v1, "files_view_close"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_close
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->dismissViewDialog()V
    return-void

    :not_close
    const-string v1, "files_view_cancel"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_cancel
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->dismissViewDialog()V
    return-void

    :not_cancel
    const-string v1, "files_view_apply"
    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/FilesPage;->isId(Landroid/view/View;Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :not_apply
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->applyViewDialog()V
    return-void

    :not_apply
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/io/File;
    if-eqz v1, :done
    check-cast v0, Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->confirmDelete(Ljava/io/File;)V

    :done
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->entries:Ljava/util/ArrayList;
    if-eqz v0, :done
    if-ltz p3, :done

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-lt p3, v1, :in_bounds
    goto :done

    :in_bounds
    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/io/File;
    if-eqz v1, :done
    check-cast v0, Ljava/io/File;

    sget-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    if-eqz v1, :not_select
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toggleSelection(Ljava/io/File;)V
    return-void

    :not_select
    sget-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    if-eqz v1, :not_dest
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-eqz v1, :done
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    return-void

    :not_dest
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-eqz v1, :open_file

    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    return-void

    :open_file
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->openFile(Ljava/io/File;)V

    :done
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p2, v0, :done

    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->deleteConfirmed()V

    :done
    return-void
.end method
