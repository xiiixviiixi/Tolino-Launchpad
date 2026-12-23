.class public final Lde/telekom/epub/ui/activities/FilesPage;
.super Ljava/lang/Object;
.source "FilesPage.java"

# In-launcher local file manager. It inflates files_page.xml into
# home_activity_content_area and lists the external storage tree on demand.

.field public static act:Landroid/app/Activity;
.field public static host:Landroid/view/ViewGroup;
.field public static pageView:Landroid/view/View;
.field public static listView:Landroid/widget/ListView;
.field public static gridView:Landroid/widget/GridView;
.field public static pathView:Landroid/widget/TextView;
.field public static emptyView:Landroid/widget/TextView;
.field public static upView:Landroid/view/View;
.field public static adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;
.field public static entries:Ljava/util/ArrayList;
.field public static currentDir:Ljava/io/File;
.field public static rootDir:Ljava/io/File;
.field public static pendingDelete:Ljava/io/File;
.field public static selected:Ljava/util/ArrayList;
.field public static sortMode:I = 0x0
.field public static viewMode:I = 0x0
.field public static showHidden:Z = false
.field public static selectMode:Z = false
.field public static destMode:Z = false
.field public static pendingOp:I = 0x0
.field public static viewDialog:Landroid/app/AlertDialog;
.field public static dialogView:Landroid/view/View;
.field public static dialogScrim:Landroid/view/View;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 8

    if-eqz p0, :done

    sput-object p0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/FilesHeader;->show(Landroid/app/Activity;)V

    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-nez v1, :sel_ready
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    sput-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;

    :sel_ready
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    const/4 v1, 0x0
    sput-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sput-boolean v1, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    sput v1, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I

    new-instance v0, Ljava/io/File;
    const-string v1, "/storage/sdcard1"
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :root_fallback
    goto :root_ok

    :root_fallback
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;
    move-result-object v0
    if-nez v0, :root_ok

    new-instance v0, Ljava/io/File;
    const-string v1, "/sdcard"
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :root_ok
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->rootDir:Ljava/io/File;
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "id"
    const-string v3, "home_activity_content_area"
    invoke-static {v0, v3, v2, v1}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :done
    check-cast v2, Landroid/view/ViewGroup;
    sput-object v2, Lde/telekom/epub/ui/activities/FilesPage;->host:Landroid/view/ViewGroup;

    sget-object v3, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;
    if-eqz v3, :build_page
        invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    if-ltz v4, :build_page

    const/4 v0, 0x0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->navVisible(Z)V
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->rootDir:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    goto :done

    :build_page
    const-string v3, "files_page"
    const-string v4, "layout"
    invoke-static {v0, v3, v4, v1}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v4
    const/4 v5, 0x0
    invoke-virtual {v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v3}, Landroid/view/View;->bringToFront()V
    sput-object v3, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;

    const/4 v4, 0x0
    invoke-static {v4}, Lde/telekom/epub/ui/activities/FilesPage;->navVisible(Z)V

    const-string v4, "files_list"
    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/ListView;
    if-eqz v5, :list_done
    check-cast v4, Landroid/widget/ListView;
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->listView:Landroid/widget/ListView;

    :list_done
    const-string v4, "files_grid"
    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    instance-of v5, v4, Landroid/widget/GridView;
    if-eqz v5, :grid_done
    check-cast v4, Landroid/widget/GridView;
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->gridView:Landroid/widget/GridView;

    :grid_done
    const-string v4, "files_path"
    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :path_done
    check-cast v4, Landroid/widget/TextView;
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->pathView:Landroid/widget/TextView;

    :path_done
    const-string v4, "files_empty"
    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :empty_done
    check-cast v4, Landroid/widget/TextView;
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->emptyView:Landroid/widget/TextView;

    :empty_done
    const-string v4, "home_activity_notes_back"
    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :up_done
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->upView:Landroid/view/View;

    :up_done
    new-instance v4, Lde/telekom/epub/ui/activities/FilesPage$Adapter;
    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/FilesPage$Adapter;-><init>(Landroid/content/Context;)V
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;

    sget-object v5, Lde/telekom/epub/ui/activities/FilesPage;->listView:Landroid/widget/ListView;
    if-eqz v5, :adapter_done
    invoke-virtual {v5, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :adapter_done
    sget-object v5, Lde/telekom/epub/ui/activities/FilesPage;->gridView:Landroid/widget/GridView;
    if-eqz v5, :grid_adapter_done
    invoke-virtual {v5, v4}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    :grid_adapter_done
    new-instance v4, Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-direct {v4}, Lde/telekom/epub/ui/activities/FilesPage$Click;-><init>()V

    sget-object v5, Lde/telekom/epub/ui/activities/FilesPage;->listView:Landroid/widget/ListView;
    if-eqz v5, :item_done
    invoke-virtual {v5, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :item_done
    sget-object v5, Lde/telekom/epub/ui/activities/FilesPage;->gridView:Landroid/widget/GridView;
    if-eqz v5, :grid_item_done
    invoke-virtual {v5, v4}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :grid_item_done
    sget-object v5, Lde/telekom/epub/ui/activities/FilesPage;->upView:Landroid/view/View;
    if-eqz v5, :up_click_done
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :up_click_done
    const-string v5, "files_select"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :sel_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :sel_wired
    const-string v5, "files_view"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :view_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :view_wired
    const-string v5, "files_action_cancel"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :cancel_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cancel_wired
    const-string v5, "files_action_copy"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :copy_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :copy_wired
    const-string v5, "files_action_move"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :move_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :move_wired
    const-string v5, "files_action_delete"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :delete_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :delete_wired
    const-string v5, "files_paste_here"
    invoke-static {p0, v3, v5}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :paste_wired
    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :paste_wired
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->applyViewMode()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    sget-object v4, Lde/telekom/epub/ui/activities/FilesPage;->rootDir:Ljava/io/File;
    invoke-static {v4}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V

    :done
    return-void
.end method

.method public static hide()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :header_done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesHeader;->hide(Landroid/app/Activity;)V

    :header_done
    const/4 v2, 0x1
    invoke-static {v2}, Lde/telekom/epub/ui/activities/FilesPage;->navVisible(Z)V

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->host:Landroid/view/ViewGroup;
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;
    if-eqz v0, :clear
    if-eqz v1, :clear
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :clear
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->dismissViewDialog()V
    const/4 v0, 0x0
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v1, :clear_sel
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :clear_sel
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    sput v0, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->host:Landroid/view/ViewGroup;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->listView:Landroid/widget/ListView;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->gridView:Landroid/widget/GridView;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->pathView:Landroid/widget/TextView;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->emptyView:Landroid/widget/TextView;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->upView:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->entries:Ljava/util/ArrayList;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->pendingDelete:Ljava/io/File;
    return-void
.end method

.method public static applyViewMode()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->listView:Landroid/widget/ListView;
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->gridView:Landroid/widget/GridView;
    sget v2, Lde/telekom/epub/ui/activities/FilesPage;->viewMode:I
    const/4 v3, 0x1
    if-eq v2, v3, :grid_mode

    if-eqz v0, :list_show_done
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :list_show_done
    if-eqz v1, :done
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    return-void

    :grid_mode
    if-eqz v0, :grid_list_done
    const/16 v2, 0x8
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :grid_list_done
    if-eqz v1, :done
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

.method public static loadDir(Ljava/io/File;)V
    .locals 8

    if-eqz p0, :done

    sput-object p0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->pathView:Landroid/widget/TextView;
    if-eqz v0, :path_done
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :path_done
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->upView:Landroid/view/View;
    if-eqz v0, :up_done

    const/4 v2, 0x1
    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    :up_done
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0x0

    :try_start
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :list_error

    goto :list_ok

    :list_error
    const/4 v1, 0x0

    :list_ok
    if-eqz v1, :unreadable_list

    array-length v2, v1
    const/4 v4, 0x0

    :copy_loop
    if-ge v4, v2, :copy_done
    aget-object v5, v1, v4
    if-eqz v5, :copy_next
    sget-boolean v6, Lde/telekom/epub/ui/activities/FilesPage;->showHidden:Z
    if-eqz v6, :copy_check
    goto :copy_add
    :copy_check
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    const-string v7, "."
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :copy_add
    goto :copy_next
    :copy_add
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :copy_next
    add-int/lit8 v4, v4, 0x1
    goto :copy_loop

    :copy_done
    new-instance v4, Lde/telekom/epub/ui/activities/FilesPage$Sort;
    invoke-direct {v4}, Lde/telekom/epub/ui/activities/FilesPage$Sort;-><init>()V
    invoke-static {v0, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    goto :sorted

    :unreadable_list
    const/4 v3, 0x1

    :sorted
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->entries:Ljava/util/ArrayList;

    sget-object v4, Lde/telekom/epub/ui/activities/FilesPage;->adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;
    if-eqz v4, :entries_done
    invoke-virtual {v4, v0}, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->setEntries(Ljava/util/ArrayList;)V

    :entries_done
    sget-object v4, Lde/telekom/epub/ui/activities/FilesPage;->emptyView:Landroid/widget/TextView;
    if-eqz v4, :empty_done

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-gtz v1, :empty_hide

    if-eqz v3, :empty_label
    const-string v1, "files_unreadable"
    const-string v2, "Cannot read this folder"
    goto :empty_text

    :empty_label
    const-string v1, "files_empty"
    const-string v2, "This folder is empty"

    :empty_text
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, 0x0
    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V
    goto :empty_done

    :empty_hide
    const/16 v1, 0x8
    invoke-virtual {v4, v1}, Landroid/view/View;->setVisibility(I)V

    :empty_done
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;
    if-eqz v0, :done
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->notifyDataSetChanged()V

    :done
    return-void
.end method

# Shows or hides the launcher bottom navigation bar (home_activity_bottom_nav).
.method private static navVisible(Z)V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "home_activity_bottom_nav"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done

    const/16 v4, 0x8
    if-eqz p0, :set
    const/4 v4, 0x0

    :set
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

.method public static goUp()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->rootDir:Ljava/io/File;
    if-eqz v0, :done
    if-eqz v1, :done

    sget-boolean v2, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    if-eqz v2, :not_dest_root
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :not_dest_root
    return-void

    :not_dest_root
    sget-boolean v2, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    if-eqz v2, :not_select_up
    const/4 v2, 0x0
    sput-boolean v2, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sget-object v2, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v2, :sel_up_clear
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :sel_up_clear
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V

    :not_select_up
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :move_up
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    const/4 v1, 0x2
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V
    return-void

    :move_up
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v0
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :done
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V

    :done
    return-void
.end method

.method public static confirmDelete(Ljava/io/File;)V
    .locals 5

    if-eqz p0, :done
    sput-object p0, Lde/telekom/epub/ui/activities/FilesPage;->pendingDelete:Ljava/io/File;

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "files_delete_title"
    const-string v3, "Delete"
    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "files_delete_message"
    const-string v3, "Delete this item? Folders are deleted with all contents."
    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-direct {v2}, Lde/telekom/epub/ui/activities/FilesPage$Click;-><init>()V

    const-string v3, "files_delete"
    const-string v4, "Delete"
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v3, "files_cancel"
    const-string v4, "Cancel"
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method

.method public static deleteConfirmed()V
    .locals 6

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->pendingDelete:Ljava/io/File;
    const/4 v1, 0x0
    sput-object v1, Lde/telekom/epub/ui/activities/FilesPage;->pendingDelete:Ljava/io/File;
    if-eqz v0, :batch

    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->deleteRecursive(Ljava/io/File;)Z
    move-result v2
    if-nez v2, :ok

    const-string v0, "files_delete_failed"
    const-string v1, "Could not delete item"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V
    return-void

    :ok
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    return-void

    :batch
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v0, :done
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-gtz v1, :done
    const/4 v2, 0x0
    const/4 v3, 0x0

    :del_loop
    if-ge v3, v1, :del_done
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static {v5}, Lde/telekom/epub/ui/activities/FilesPage;->deleteRecursive(Ljava/io/File;)Z
    move-result v4
    if-nez v4, :del_next
    add-int/lit8 v2, v2, 0x1

    :del_next
    add-int/lit8 v3, v3, 0x1
    goto :del_loop

    :del_done
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    if-lez v2, :done
    const-string v0, "files_delete_failed"
    const-string v1, "Could not delete item"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static deleteRecursive(Ljava/io/File;)Z
    .locals 6

    if-eqz p0, :fail

    :try_start
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    move-result v0
    if-eqz v0, :delete_self
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :delete_self
    array-length v2, v1
    const/4 v3, 0x0

    :loop
    if-ge v3, v2, :delete_self
    aget-object v4, v1, v3
    invoke-static {v4}, Lde/telekom/epub/ui/activities/FilesPage;->deleteRecursive(Ljava/io/File;)Z
    move-result v5
    if-eqz v5, :fail
    add-int/lit8 v3, v3, 0x1
    goto :loop

    :delete_self
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    move-result v0
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :fail

    return v0

    :fail
    const/4 v0, 0x0
    return v0
.end method

.method public static openFile(Ljava/io/File;)V
    .locals 8

    if-eqz p0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :done

    new-instance v1, Landroid/content/Intent;
    const-string v3, "android.intent.action.VIEW"
    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    :try_start
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    const-string v4, ".apk"
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    invoke-static {p0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object v5
    if-eqz v4, :not_apk

    const-string v3, "application/vnd.android.package-archive"
    goto :set_data

    :not_apk
    const-string v3, "*/*"
    const/16 v4, 0x2e
    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    const/4 v6, 0x0
    if-lt v4, v6, :ext_ready
    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;
    move-result-object v4
    invoke-virtual {v4, v3}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    if-nez v3, :ext_ready
    const-string v3, "*/*"

    :ext_ready
    :set_data
    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    const v4, 0x10000001
    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end
    .catch Landroid/content/ActivityNotFoundException; {:try_start .. :try_end} :no_app
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :no_app

    goto :done

    :no_app
    const-string v1, "files_no_app"
    const-string v2, "No app can open this file"
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :fallback

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "string"
    invoke-static {v1, p0, v3, v2}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :fallback

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v4
    return-object v4

    :fallback
    return-object p1
.end method

.method public static toast(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    const/4 v1, 0x0
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :done
    return-void
.end method

.method public static rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method public static child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    const/4 v0, 0x0
    if-eqz p1, :done

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-static {v1, p2, v3, v2}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :done
    instance-of v5, p0, Landroid/app/Activity;
    if-eqz v5, :done
    check-cast p0, Landroid/app/Activity;
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0

    :done
    return-object v0
.end method

.method public static isId(Landroid/view/View;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0
    if-eqz p0, :done
    if-eqz p1, :done
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :done
    invoke-virtual {p0}, Landroid/view/View;->getId()I
    move-result v2
    if-ne v2, v1, :done
    const/4 v0, 0x1

    :done
    return v0
.end method

.method public static toggleSelect()V
    .locals 3

    sget-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    if-eqz v0, :not_dest
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    sput v0, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v1, :dest_clear
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :dest_clear
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    return-void

    :not_dest
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-nez v1, :have_sel
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    sput-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;

    :have_sel
    sget-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    if-eqz v0, :turn_on
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    return-void

    :turn_on
    const/4 v0, 0x1
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    return-void
.end method

.method public static updateSelectionUi()V
    .locals 8

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->pageView:Landroid/view/View;
    if-eqz v1, :done

    sget-boolean v6, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sget-boolean v7, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    or-int v5, v6, v7

    const/16 v4, 0x8
    if-nez v5, :inactive_ready
    const/4 v4, 0x0

    :inactive_ready
    const-string v2, "files_select"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_select_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_select_btn
    const-string v2, "files_view"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_view_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_view_btn
    const/16 v4, 0x8
    if-eqz v5, :active_ready
    const/4 v4, 0x0

    :active_ready
    const-string v2, "files_action_cancel"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_cancel_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_cancel_btn
    const/16 v4, 0x8
    if-eqz v6, :select_actions_ready
    const/4 v4, 0x0

    :select_actions_ready
    const-string v2, "files_action_copy"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_copy_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_copy_btn
    const-string v2, "files_action_move"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_move_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_move_btn
    const-string v2, "files_action_delete"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :no_delete_btn
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :no_delete_btn
    const/16 v4, 0x8
    if-eqz v7, :paste_ready
    const/4 v4, 0x0

    :paste_ready
    const-string v2, "files_paste_here"
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method
.method public static toggleSelection(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-nez v0, :have_list
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;

    :have_list
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :add_path
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto :changed

    :add_path
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :changed
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->adapter:Lde/telekom/epub/ui/activities/FilesPage$Adapter;
    if-eqz v0, :done
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->notifyDataSetChanged()V

    :done
    return-void
.end method

.method public static beginTransfer(I)V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v0, :need_sel
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-gtz v1, :has_sel

    :need_sel
    const-string v0, "files_select_first"
    const-string v1, "Select at least one item"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V
    return-void

    :has_sel
    sput p0, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I
    const/4 v0, 0x1
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    const-string v0, "files_choose_dest"
    const-string v1, "Choose a destination folder"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V
    return-void
.end method

.method public static pasteHere()V
    .locals 9

    sget-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    if-eqz v0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v1, :done
    sget v2, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I
    const/4 v3, 0x0
    const/4 v4, 0x0

    :loop
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ge v4, v5, :loop_done
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    new-instance v6, Ljava/io/File;
    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v6}, Ljava/io/File;->exists()Z
    move-result v5
    if-eqz v5, :next
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v7
    invoke-static {v0, v7}, Lde/telekom/epub/ui/activities/FilesPage;->uniqueTarget(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    move-result-object v7
    const/4 v5, 0x2
    if-ne v2, v5, :copy_path
    invoke-virtual {v6, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    move-result v5
    if-eqz v5, :copy_path
    goto :next

    :copy_path
    invoke-static {v6, v7}, Lde/telekom/epub/ui/activities/FilesPage;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z
    move-result v5
    if-eqz v5, :failed
    const/4 v5, 0x2
    if-ne v2, v5, :next
    invoke-static {v6}, Lde/telekom/epub/ui/activities/FilesPage;->deleteRecursive(Ljava/io/File;)Z
    goto :next

    :failed
    add-int/lit8 v3, v3, 0x1

    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop

    :loop_done
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->destMode:Z
    sput-boolean v0, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    sput v0, Lde/telekom/epub/ui/activities/FilesPage;->pendingOp:I
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->updateSelectionUi()V
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V
    if-lez v3, :done
    const-string v0, "files_transfer_failed"
    const-string v1, "Could not complete the action"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V

    :done
    return-void
.end method

.method public static copyRecursive(Ljava/io/File;Ljava/io/File;)Z
    .locals 8

    const/4 v0, 0x0
    if-eqz p0, :done
    if-eqz p1, :done

    :try_start
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    move-result v1
    if-eqz v1, :copy_file
    invoke-virtual {p1}, Ljava/io/File;->exists()Z
    move-result v1
    if-nez v1, :dir_exists
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    :dir_exists
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v1
    if-eqz v1, :dir_ok
    const/4 v0, 0x1
    goto :try_done

    :dir_ok
    array-length v2, v1
    const/4 v3, 0x0

    :dir_loop
    if-ge v3, v2, :dir_ok_done
    aget-object v4, v1, v3
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    new-instance v5, Ljava/io/File;
    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/FilesPage;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z
    move-result v6
    if-eqz v6, :dir_fail
    add-int/lit8 v3, v3, 0x1
    goto :dir_loop

    :dir_ok_done
    const/4 v0, 0x1
    goto :try_done

    :dir_fail
    const/4 v0, 0x0
    goto :try_done

    :copy_file
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v3, 0x2000
    new-array v3, v3, [B

    :read_loop
    invoke-virtual {v1, v3}, Ljava/io/FileInputStream;->read([B)I
    move-result v4
    const/4 v5, -0x1
    if-eq v4, v5, :read_done
    const/4 v6, 0x0
    invoke-virtual {v2, v3, v6, v4}, Ljava/io/FileOutputStream;->write([BII)V
    goto :read_loop

    :read_done
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    const/4 v0, 0x1
    :try_end
    :try_done
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    return v0

    :catch
    const/4 v0, 0x0
    :done
    return v0
.end method

.method public static uniqueTarget(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 7

    new-instance v0, Ljava/io/File;
    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :done
    const/16 v1, 0x2e
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v2
    if-gtz v2, :split_ext
    const-string v3, ""
    move-object v4, p1
    goto :split_done

    :split_ext
    const/4 v1, 0x0
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3

    :split_done
    const/4 v5, 0x1

    :loop
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, " ("
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v2, ")"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v0, Ljava/io/File;
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :done
    add-int/lit8 v5, v5, 0x1
    const/16 v2, 0x3e8
    if-ge v5, v2, :loop

    :done
    return-object v0
.end method

.method public static confirmDeleteSelected()V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v0, :need_sel
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-gtz v1, :has_sel

    :need_sel
    const-string v0, "files_select_first"
    const-string v1, "Select at least one item"
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->toast(Ljava/lang/String;)V
    return-void

    :has_sel
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    const/4 v1, 0x0
    sput-object v1, Lde/telekom/epub/ui/activities/FilesPage;->pendingDelete:Ljava/io/File;
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "files_delete_title"
    const-string v3, "Delete"
    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v2, "files_delete_selected_message"
    const-string v3, "Delete selected items? Folders are deleted with all contents."
    invoke-static {v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v2, Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-direct {v2}, Lde/telekom/epub/ui/activities/FilesPage$Click;-><init>()V
    const-string v3, "files_delete"
    const-string v4, "Delete"
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v3, "files_cancel"
    const-string v4, "Cancel"
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/FilesPage;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method

.method public static showViewDialog()V
    .locals 7

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->viewDialog:Landroid/app/AlertDialog;
    if-eqz v1, :no_dialog
    return-void

    :no_dialog
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "files_view_dialog"
    const-string v5, "layout"
    invoke-static {v2, v4, v5, v3}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    const/4 v5, 0x0
    if-eqz v4, :done
    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v2
    invoke-virtual {v2, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    sput-object v2, Lde/telekom/epub/ui/activities/FilesPage;->dialogView:Landroid/view/View;

    sget v3, Lde/telekom/epub/ui/activities/FilesPage;->sortMode:I
    const/4 v4, 0x1
    if-eq v3, v4, :pick_size
    const/4 v4, 0x2
    if-eq v3, v4, :pick_date
    const-string v3, "files_view_sort_name"
    goto :pick_done

    :pick_size
    const-string v3, "files_view_sort_size"
    goto :pick_done

    :pick_date
    const-string v3, "files_view_sort_date"

    :pick_done
    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :no_check
    check-cast v3, Landroid/widget/RadioButton;
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setChecked(Z)V

    :no_check
    sget v3, Lde/telekom/epub/ui/activities/FilesPage;->viewMode:I
    const/4 v4, 0x1
    if-eq v3, v4, :pick_grid
    const-string v3, "files_view_mode_list"
    goto :pick_view_done

    :pick_grid
    const-string v3, "files_view_mode_grid"

    :pick_view_done
    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :no_view_check
    check-cast v3, Landroid/widget/RadioButton;
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setChecked(Z)V

    :no_view_check
    const-string v4, "files_view_show_hidden"
    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :no_hidden_check
    check-cast v4, Landroid/widget/CheckBox;
    sget-boolean v3, Lde/telekom/epub/ui/activities/FilesPage;->showHidden:Z
    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    :no_hidden_check
    new-instance v3, Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-direct {v3}, Lde/telekom/epub/ui/activities/FilesPage$Click;-><init>()V
    const-string v4, "files_view_close"
    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :no_close
    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :no_close
    const-string v4, "files_view_cancel"
    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :no_cancel
    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :no_cancel
    const-string v4, "files_view_apply"
    invoke-static {v0, v2, v4}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :no_apply
    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :no_apply
    new-instance v4, Landroid/app/AlertDialog$Builder;
    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v4
    sput-object v4, Lde/telekom/epub/ui/activities/FilesPage;->viewDialog:Landroid/app/AlertDialog;
    invoke-virtual {v4}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;
    move-result-object v3
    if-eqz v3, :no_win
    const/4 v5, 0x2
    invoke-virtual {v3, v5}, Landroid/view/Window;->clearFlags(I)V

    :no_win
    new-instance v3, Lde/telekom/epub/ui/activities/FilesPage$Dismiss;
    invoke-direct {v3}, Lde/telekom/epub/ui/activities/FilesPage$Dismiss;-><init>()V
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->showDialogScrim()V
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    :done
    return-void
.end method

.method public static showDialogScrim()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->host:Landroid/view/ViewGroup;
    if-eqz v1, :done
    sget-object v2, Lde/telekom/epub/ui/activities/FilesPage;->dialogScrim:Landroid/view/View;
    if-nez v2, :done
    new-instance v2, Landroid/view/View;
    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/4 v3, -0x1
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    const/4 v0, -0x1
    invoke-direct {v3, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    sput-object v2, Lde/telekom/epub/ui/activities/FilesPage;->dialogScrim:Landroid/view/View;

    :done
    return-void
.end method

.method public static hideDialogScrim()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->dialogScrim:Landroid/view/View;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :clear
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :clear
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->dialogScrim:Landroid/view/View;

    :done
    return-void
.end method

.method public static cleanupViewDialog()V
    .locals 1

    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->hideDialogScrim()V
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->viewDialog:Landroid/app/AlertDialog;
    sput-object v0, Lde/telekom/epub/ui/activities/FilesPage;->dialogView:Landroid/view/View;
    return-void
.end method

.method public static dismissViewDialog()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->viewDialog:Landroid/app/AlertDialog;
    if-eqz v0, :cleanup
    :try_start
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch

    :catch
    :cleanup
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->cleanupViewDialog()V

    :done
    return-void
.end method

.method public static applyViewDialog()V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->dialogView:Landroid/view/View;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/FilesPage;->act:Landroid/app/Activity;
    if-eqz v1, :done
    const/4 v2, 0x0
    const-string v3, "files_view_sort_size"
    invoke-static {v1, v0, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :check_date
    check-cast v3, Landroid/widget/RadioButton;
    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z
    move-result v4
    if-eqz v4, :check_date
    const/4 v2, 0x1
    goto :apply

    :check_date
    const-string v3, "files_view_sort_date"
    invoke-static {v1, v0, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :apply
    check-cast v3, Landroid/widget/RadioButton;
    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z
    move-result v4
    if-eqz v4, :apply
    const/4 v2, 0x2

    :apply
    const-string v3, "files_view_mode_grid"
    invoke-static {v1, v0, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :view_apply_done
    check-cast v3, Landroid/widget/RadioButton;
    invoke-virtual {v3}, Landroid/widget/RadioButton;->isChecked()Z
    move-result v4
    if-nez v4, :view_apply_grid
    const/4 v4, 0x0
    goto :view_apply_set

    :view_apply_grid
    const/4 v4, 0x1

    :view_apply_set
    sput v4, Lde/telekom/epub/ui/activities/FilesPage;->viewMode:I

    :view_apply_done
    const-string v3, "files_view_show_hidden"
    invoke-static {v1, v0, v3}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :hidden_apply_done
    check-cast v3, Landroid/widget/CheckBox;
    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v4
    sput-boolean v4, Lde/telekom/epub/ui/activities/FilesPage;->showHidden:Z

    :hidden_apply_done
    sput v2, Lde/telekom/epub/ui/activities/FilesPage;->sortMode:I
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->dismissViewDialog()V
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->applyViewMode()V
    sget-object v0, Lde/telekom/epub/ui/activities/FilesPage;->currentDir:Ljava/io/File;
    invoke-static {v0}, Lde/telekom/epub/ui/activities/FilesPage;->loadDir(Ljava/io/File;)V

    :done
    return-void
.end method
