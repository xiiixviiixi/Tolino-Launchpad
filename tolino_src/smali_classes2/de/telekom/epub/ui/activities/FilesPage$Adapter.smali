.class public final Lde/telekom/epub/ui/activities/FilesPage$Adapter;
.super Landroid/widget/BaseAdapter;
.source "FilesPage.java"

.field private final context:Landroid/content/Context;
.field private final inflater:Landroid/view/LayoutInflater;
.field private final clickListener:Lde/telekom/epub/ui/activities/FilesPage$Click;
.field private entriesList:Ljava/util/ArrayList;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->context:Landroid/content/Context;
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    iput-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->inflater:Landroid/view/LayoutInflater;

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->entriesList:Ljava/util/ArrayList;

    new-instance v0, Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-direct {v0}, Lde/telekom/epub/ui/activities/FilesPage$Click;-><init>()V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->clickListener:Lde/telekom/epub/ui/activities/FilesPage$Click;
    return-void
.end method

.method public setEntries(Ljava/util/ArrayList;)V
    .locals 1

    if-eqz p1, :use_empty
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->entriesList:Ljava/util/ArrayList;
    return-void

    :use_empty
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->entriesList:Ljava/util/ArrayList;
    return-void
.end method

.method public getCount()I
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->entriesList:Ljava/util/ArrayList;
    if-eqz v0, :zero

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0

    :zero
    const/4 v0, 0x0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->entriesList:Ljava/util/ArrayList;
    if-eqz v0, :null

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    return-object v0

    :null
    const/4 v0, 0x0
    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1
    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    if-nez p2, :have_view

    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->context:Landroid/content/Context;
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v7
    sget v10, Lde/telekom/epub/ui/activities/FilesPage;->viewMode:I
    const/4 v11, 0x1
    if-ne v10, v11, :list_row_layout
    const-string v8, "files_page_grid_item"
    goto :row_layout_done

    :list_row_layout
    const-string v8, "files_page_row"

    :row_layout_done
    const-string v9, "layout"
    invoke-static {v1, v8, v9, v7}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v8
    if-eqz v8, :null_view

    iget-object v1, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->inflater:Landroid/view/LayoutInflater;
    const/4 v7, 0x0
    invoke-virtual {v1, v8, p3, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p2

    :have_view
    if-eqz p2, :null_view

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->getItem(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/io/File;
    if-eqz v0, :return_view

    iget-object v1, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->context:Landroid/content/Context;

    const-string v7, "files_row_indicator"
    invoke-static {v1, p2, v7}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;

    const-string v7, "files_row_name"
    invoke-static {v1, p2, v7}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;

    const-string v7, "files_row_size"
    invoke-static {v1, p2, v7}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;

    const-string v7, "files_row_delete"
    invoke-static {v1, p2, v7}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v5

    const-string v7, "files_row_check"
    invoke-static {v1, p2, v7}, Lde/telekom/epub/ui/activities/FilesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v11
    check-cast v11, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z
    move-result v6
    if-eqz v6, :not_dir
    const-string v8, "ic_files_dir"
    goto :icon_set

    :not_dir
    const-string v8, "ic_files_file"
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v7
    const/16 v9, 0x2e
    invoke-virtual {v7, v9}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v9
    if-ltz v9, :icon_set
    add-int/lit8 v9, v9, 0x1
    invoke-virtual {v7, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v7
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v7

    const-string v9, "apk"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_apk
    const-string v8, "ic_files_apk"
    goto :icon_set

    :not_apk
    const-string v9, "pdf"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_pdf
    const-string v8, "ic_files_pdf"
    goto :icon_set

    :not_pdf
    const-string v9, "jpg"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_jpg
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_jpg
    const-string v9, "jpeg"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_jpeg
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_jpeg
    const-string v9, "png"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_png
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_png
    const-string v9, "gif"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_gif
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_gif
    const-string v9, "bmp"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_bmp
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_bmp
    const-string v9, "webp"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_img_webp
    const-string v8, "ic_files_image"
    goto :icon_set

    :not_img_webp
    const-string v9, "epub"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_book_epub
    const-string v8, "ic_files_book"
    goto :icon_set

    :not_book_epub
    const-string v9, "mobi"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_book_mobi
    const-string v8, "ic_files_book"
    goto :icon_set

    :not_book_mobi
    const-string v9, "txt"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_book_txt
    const-string v8, "ic_files_book"
    goto :icon_set

    :not_book_txt
    const-string v9, "cbz"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_book_cbz
    const-string v8, "ic_files_book"
    goto :icon_set

    :not_book_cbz
    const-string v9, "cbr"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_book_cbr
    const-string v8, "ic_files_book"
    goto :icon_set

    :not_book_cbr
    const-string v9, "rtf"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_rtf
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_rtf
    const-string v9, "md"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_md
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_md
    const-string v9, "log"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_log
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_log
    const-string v9, "csv"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_csv
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_csv
    const-string v9, "ini"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_ini
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_ini
    const-string v9, "conf"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_conf
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_conf
    const-string v9, "json"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_json
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_json
    const-string v9, "xml"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_xml
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_xml
    const-string v9, "html"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :not_text_html
    const-string v8, "ic_files_text"
    goto :icon_set

    :not_text_html
    const-string v9, "htm"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :icon_set
    const-string v8, "ic_files_text"

    :icon_set
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v9
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v10
    const-string v7, "drawable"
    invoke-static {v9, v8, v7, v10}, Lde/telekom/epub/ui/activities/FilesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v7
    if-eqz v2, :no_indicator
    if-eqz v7, :no_indicator
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    :no_indicator
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v7
    if-eqz v3, :no_name
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :no_name
    if-nez v6, :dir_size
    invoke-virtual {v0}, Ljava/io/File;->length()J
    move-result-wide v8
    invoke-static {v1, v8, v9}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;
    move-result-object v7
    goto :size_set

    :dir_size
    const-string v7, "--"

    :size_set
    if-eqz v4, :no_size
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :no_size
    if-eqz v5, :no_delete
    invoke-virtual {v5, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    iget-object v7, p0, Lde/telekom/epub/ui/activities/FilesPage$Adapter;->clickListener:Lde/telekom/epub/ui/activities/FilesPage$Click;
    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :no_delete
    sget-boolean v8, Lde/telekom/epub/ui/activities/FilesPage;->selectMode:Z
    if-eqz v8, :row_normal
    if-eqz v11, :sel_check_done
    const/4 v8, 0x0
    invoke-virtual {v11, v8}, Landroid/view/View;->setVisibility(I)V
    const/4 v8, 0x0
    sget-object v9, Lde/telekom/epub/ui/activities/FilesPage;->selected:Ljava/util/ArrayList;
    if-eqz v9, :sel_no_list
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v10
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v8
    :sel_no_list
    invoke-virtual {v11, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    :sel_check_done
    if-eqz v5, :row_done
    const/16 v8, 0x8
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V
    goto :row_done

    :row_normal
    if-eqz v11, :normal_check_done
    const/16 v8, 0x8
    invoke-virtual {v11, v8}, Landroid/view/View;->setVisibility(I)V

    :normal_check_done
    if-eqz v5, :row_done
    const/16 v8, 0x8
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    :row_done
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :return_view
    return-object p2

    :null_view
    const/4 v0, 0x0
    return-object v0
.end method
