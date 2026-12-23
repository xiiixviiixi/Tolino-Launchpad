.class public Lde/telekom/epub/ui/activities/FilesDeleteTask;
.super Landroid/os/AsyncTask;
.source "FilesDeleteTask.java"

.field private act:Landroid/app/Activity;
.field private batch:Z
.field private dialog:Landroid/app/AlertDialog;
.field private failedCount:I
.field private messageView:Landroid/widget/TextView;
.field private paths:Ljava/util/ArrayList;
.field private progressBar:Landroid/widget/ProgressBar;
.field private total:I

.method public constructor <init>(Landroid/app/Activity;Ljava/util/ArrayList;Z)V
    .locals 0

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->act:Landroid/app/Activity;
    iput-object p2, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->paths:Ljava/util/ArrayList;
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->batch:Z

    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/util/ArrayList;Z)V
    .locals 4

    if-eqz p0, :done
    if-eqz p1, :done
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :done

    new-instance v1, Lde/telekom/epub/ui/activities/FilesDeleteTask;
    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/FilesDeleteTask;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;Z)V
    const/4 v2, 0x0
    new-array v2, v2, [Ljava/lang/Object;
    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :done
    return-void
.end method

.method private collect(Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 5

    if-eqz p1, :done
    invoke-virtual {p1}, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :done

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :add_self

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :add_self

    const/4 v2, 0x0
    array-length v3, v1

    :child_loop
    if-ge v2, v3, :add_self
    aget-object v4, v1, v2
    invoke-direct {p0, v4, p2}, Lde/telekom/epub/ui/activities/FilesDeleteTask;->collect(Ljava/io/File;Ljava/util/ArrayList;)V
    add-int/lit8 v2, v2, 0x1
    goto :child_loop

    :add_self
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :done
    return-void
.end method

.method protected onPreExecute()V
    .locals 12

    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    :try_start
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->act:Landroid/app/Activity;
    if-eqz v0, :pre_done

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "files_delete_progress"
    const-string v4, "layout"
    invoke-static {v1, v3, v4, v2}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :pre_done

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v4
    const/4 v5, 0x0
    invoke-virtual {v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :pre_done

    const-string v3, "files_delete_progress_message"
    const-string v4, "id"
    invoke-static {v1, v3, v4, v2}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {v5, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/widget/TextView;
    if-eqz v4, :pre_done
    check-cast v3, Landroid/widget/TextView;
    iput-object v3, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->messageView:Landroid/widget/TextView;

    const-string v4, "files_deleting_preparing"
    const-string v6, "Preparing..."
    invoke-static {v4, v6}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v3, "files_delete_progress_bar"
    const-string v4, "id"
    invoke-static {v1, v3, v4, v2}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    invoke-virtual {v5, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/widget/ProgressBar;
    if-eqz v4, :pre_done
    check-cast v3, Landroid/widget/ProgressBar;
    iput-object v3, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->progressBar:Landroid/widget/ProgressBar;

    new-instance v4, Landroid/app/AlertDialog$Builder;
    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v6, "files_deleting_title"
    const-string v7, "Deleting"
    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 v6, 0x0
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v4
    if-eqz v4, :pre_done
    iput-object v4, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->dialog:Landroid/app/AlertDialog;
    invoke-virtual {v4, v6}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :pre_fail
    goto :pre_done

    :pre_fail
    const/4 v0, 0x0
    iput-object v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->dialog:Landroid/app/AlertDialog;

    :pre_done
    return-void
.end method

.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    :try_start
    const/4 v0, 0x0
    iput v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->failedCount:I

    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->paths:Ljava/util/ArrayList;
    if-eqz v0, :bg_end

    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v3

    :collect_loop
    if-ge v2, v3, :collect_done
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-direct {p0, v5, v1}, Lde/telekom/epub/ui/activities/FilesDeleteTask;->collect(Ljava/io/File;Ljava/util/ArrayList;)V
    add-int/lit8 v2, v2, 0x1
    goto :collect_loop

    :collect_done
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    iput v2, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->total:I
    if-lez v2, :bg_end

    const/4 v0, 0x0
    const/4 v3, 0x1
    new-array v4, v3, [Ljava/lang/Object;
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    aput-object v5, v4, v0
    invoke-virtual {p0, v4}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    div-int/lit8 v3, v2, 0x32
    if-gtz v3, :step_ok
    const/4 v3, 0x1

    :step_ok
    const/4 v4, 0x0
    const/4 v5, 0x0
    const/4 v6, 0x0

    :delete_loop
    if-ge v6, v2, :delete_done
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    move-result v8
    if-eqz v8, :check_fail
    goto :deleted_ok

    :check_fail
    invoke-virtual {v7}, Ljava/io/File;->exists()Z
    move-result v8
    if-eqz v8, :deleted_ok
    add-int/lit8 v5, v5, 0x1

    :deleted_ok
    add-int/lit8 v6, v6, 0x1
    add-int/lit8 v4, v4, 0x1
    if-eq v4, v2, :publish_here
    rem-int v7, v4, v3
    if-nez v7, :delete_loop

    :publish_here
    const/4 v7, 0x1
    new-array v8, v7, [Ljava/lang/Object;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const/4 v10, 0x0
    aput-object v9, v8, v10
    invoke-virtual {p0, v8}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V
    goto :delete_loop

    :delete_done
    iput v5, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->failedCount:I
    goto :bg_end
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :bg_fail

    :bg_end
    const/4 v0, 0x0
    return-object v0

    :bg_fail
    const/4 v0, 0x1
    iput v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->failedCount:I
    const/4 v0, 0x0
    return-object v0
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Object;)V
    .locals 9

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    if-eqz p1, :done
    array-length v0, p1
    if-lez v0, :done

    const/4 v0, 0x0
    aget-object v1, p1, v0
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->total:I
    if-gtz v2, :total_ok
    const/4 v2, 0x1

    :total_ok
    iget-object v3, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->progressBar:Landroid/widget/ProgressBar;
    if-eqz v3, :update_text
    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setMax(I)V
    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :update_text
    iget-object v3, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->messageView:Landroid/widget/TextView;
    if-eqz v3, :done

    const-string v4, "files_deleting_progress"
    const-string v5, "Deleting %1$d of %2$d..."
    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4

    const/4 v5, 0x2
    new-array v5, v5, [Ljava/lang/Object;
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v5, v0
    const/4 v0, 0x1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v5, v0

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :done
    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    :try_start
    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->dialog:Landroid/app/AlertDialog;
    if-eqz v0, :dismiss_ok
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :dismiss_fail
    goto :dismiss_ok

    :dismiss_fail
    :dismiss_ok
    const/4 v1, 0x0
    iput-object v1, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->dialog:Landroid/app/AlertDialog;
    iput-object v1, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->messageView:Landroid/widget/TextView;
    iput-object v1, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->progressBar:Landroid/widget/ProgressBar;

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->batch:Z
    if-eqz v0, :reload

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v0, :clear_ok
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :clear_ok
    sput-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sput-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V

    :reload
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    if-eqz v0, :check_fail
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V

    :check_fail
    iget v0, p0, Lde/telekom/epub/ui/activities/FilesDeleteTask;->failedCount:I
    if-lez v0, :done

    const-string v0, "files_delete_failed"
    const-string v1, "Could not delete item"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V

    :done
    return-void
.end method
