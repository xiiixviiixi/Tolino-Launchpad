.class public final Lde/telekom/epub/ui/activities/NotesPage;
.super Ljava/lang/Object;
.source "NotesPage.java"

# Local Keep-style notes page for the launcher.
# Records live in getFilesDir()/notes.dat:
#   id U+001F kind U+001F title U+001F body U+001F flags U+001F image
#   records separated by U+001E
# kind: T = text (body is HTML), C = checklist (body is lines, flags 0/1),
#       D = drawing (image is a PNG file name next to notes.dat).

.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;
.implements Landroid/text/TextWatcher;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Ljava/lang/Runnable;

.field private static act:Landroid/app/Activity;
.field private static host:Landroid/view/ViewGroup;
.field private static topBar:Landroid/view/View;
.field private static self:Lde/telekom/epub/ui/activities/NotesPage;
.field public static pageView:Landroid/view/View;
.field private static grid:Landroid/widget/LinearLayout;
.field private static listScroll:Landroid/view/View;
.field private static editor:Landroid/view/View;
.field private static titleEdit:Landroid/widget/EditText;
.field private static bodyEdit:Landroid/widget/EditText;
.field private static todoBox:Landroid/widget/LinearLayout;
.field private static todoScroll:Landroid/view/View;
.field private static emptyView:Landroid/view/View;
.field private static addRow:Landroid/view/View;
.field private static headerBack:Landroid/view/View;
.field private static headerDelete:Landroid/view/View;
.field private static headerClear:Landroid/view/View;
.field private static curId:Ljava/lang/String;
.field private static curKind:I
.field private static curFlags:Ljava/lang/String;
.field private static editing:Z

.field private static drawOverlay:Landroid/view/View;
.field private static canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
.field private static drawId:Ljava/lang/String;
.field private static drawImage:Ljava/lang/String;
.field private static loading:Z
.field private static dialogAction:I
.field private static handler:Landroid/os/Handler;
.field private static notes:Ljava/util/ArrayList;
.field private static todoBody:Ljava/lang/String;
.field private static todoFlags:Ljava/lang/String;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static self()Lde/telekom/epub/ui/activities/NotesPage;
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->self:Lde/telekom/epub/ui/activities/NotesPage;
    if-nez v0, :done
    new-instance v0, Lde/telekom/epub/ui/activities/NotesPage;
    invoke-direct {v0}, Lde/telekom/epub/ui/activities/NotesPage;-><init>()V
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->self:Lde/telekom/epub/ui/activities/NotesPage;

    :done
    return-object v0
.end method

.method private static rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    const-string v0, "id"
    invoke-virtual {p0, p1, v0, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private static child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0
    if-eqz p1, :done

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, p2, v2}, Lde/telekom/epub/ui/activities/NotesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0

    :done
    return-object v0
.end method

.method private static ridS(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    const-string v0, "string"
    invoke-virtual {p0, p1, v0, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private static dp(F)I
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :zero

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p0, v0
    invoke-static {p0}, Ljava/lang/Math;->round(F)I
    move-result v0
    return v0

    :zero
    const/4 v0, 0x0
    return v0
.end method

.method private static dr(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    const/4 v0, 0x0
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v1, :done

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-static {v2, p0, v3}, Lde/telekom/epub/ui/activities/NotesPage;->ridD(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0

    :done
    return-object v0
.end method

.method private static ridD(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    const-string v0, "drawable"
    invoke-virtual {p0, p1, v0, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method


.method private static str(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :fallback

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, p0, v2}, Lde/telekom/epub/ui/activities/NotesPage;->ridS(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :fallback
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :fallback
    return-object p0
.end method

.method private static hideKeyboard()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/app/Activity;->getCurrentFocus()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done
    const-string v2, "input_method"
    invoke-virtual {v0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/inputmethod/InputMethodManager;
    if-eqz v2, :done
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object v3
    const/4 v1, 0x0
    invoke-virtual {v2, v3, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :done
    return-void
.end method

.method private static focusLastTodo()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -0x1

    :loop
    if-gez v1, :done
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-nez v3, :found
    add-int/lit8 v1, v1, -0x1
    goto :loop

    :found
    check-cast v2, Landroid/view/ViewGroup;
    const/4 v1, 0x1
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    :done
    return-void
.end method

.method private static fillTodo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v0, :done

    # keep the add item button, re-add it at the bottom
    sget-object v7, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    const/4 v8, 0x0
    if-eqz v7, :add_detached
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v8
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :add_detached
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V
    if-eqz p0, :empty

    const-string v1, "\n"
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0

    :loop
    array-length v3, v1
    if-ge v2, v3, :empty
    aget-object v3, v1, v2
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    if-eqz v4, :next

    const/4 v4, 0x0
    if-eqz p1, :flag_done
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v5
    if-le v5, v2, :flag_read
    goto :flag_done

    :flag_read
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C
    move-result v5
    const/16 v6, 0x31
    if-ne v5, v6, :flag_done
    const/4 v4, 0x1

    :flag_done
    invoke-static {v3, v4}, Lde/telekom/epub/ui/activities/NotesPage;->addTodoRow(Ljava/lang/String;Z)V

    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop

    :empty
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    if-nez v1, :rows_ok
    const-string v1, ""
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/NotesPage;->addTodoRow(Ljava/lang/String;Z)V

    :rows_ok
    if-eqz v7, :done
    if-eqz v8, :no_lp
    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :done

    :no_lp
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :done
    return-void
.end method

.method private static confirmDelete()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    if-eqz v0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    const/4 v1, 0x1
    sput v1, Lde/telekom/epub/ui/activities/NotesPage;->dialogAction:I
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "notes_delete_title"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "notes_delete_message"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v3
    const-string v2, "notes_delete_confirm"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v2, "notes_cancel"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :done
    return-void
.end method

.method private static confirmDiscardDraw()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
    if-eqz v0, :close
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NoteDrawView;->hasChanges()Z
    move-result v0
    if-eqz v0, :close
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :close

    const/4 v1, 0x2
    sput v1, Lde/telekom/epub/ui/activities/NotesPage;->dialogAction:I
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "notes_discard_title"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v2, "notes_discard_message"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v3
    const-string v2, "notes_discard_confirm"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v2, "notes_cancel"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void

    :close
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeDraw()V
    return-void
.end method

.method public static handleBack()Z
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :no
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    if-nez v0, :draw
    sget-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    if-nez v0, :editor
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    if-nez v0, :page

    :no
    const/4 v0, 0x0
    return v0

    :draw
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->confirmDiscardDraw()V
    const/4 v0, 0x1
    return v0

    :editor
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeEditor()V
    const/4 v0, 0x1
    return v0

    :page
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hide()V
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showPage(Landroid/app/Activity;I)V
    const/4 v0, 0x1
    return v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const/4 v0, -0x1
    if-ne p2, v0, :done
    sget v0, Lde/telekom/epub/ui/activities/NotesPage;->dialogAction:I
    const/4 v1, 0x1
    if-eq v0, v1, :delete
    const/4 v1, 0x2
    if-eq v0, v1, :discard
    goto :reset

    :delete
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->deleteNote()V
    goto :reset

    :discard
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeDraw()V

    :reset
    const/4 v0, 0x0
    sput v0, Lde/telekom/epub/ui/activities/NotesPage;->dialogAction:I

    :done
    return-void
.end method


.method public static show(Landroid/app/Activity;)V
    .locals 10

    if-eqz p0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    sput-object p0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->setupHeaderButtons()V
    const/4 v0, 0x1
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V
    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setActiveNav(Landroid/app/Activity;I)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v9

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    # content area
    const-string v2, "home_activity_content_area"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v5
    instance-of v6, v5, Landroid/view/ViewGroup;
    if-eqz v6, :done
    check-cast v5, Landroid/view/ViewGroup;
    sput-object v5, Lde/telekom/epub/ui/activities/NotesPage;->host:Landroid/view/ViewGroup;

    # A page left over from a recreated HomeActivity is not a child any more:
    # in that case build again instead of returning.
    sget-object v7, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    if-eqz v7, :build_page
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v7
    if-gez v7, :build_page
    goto :done

    :build_page

    # inflate the page
    const-string v2, "notes_page"
    const-string v3, "layout"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v3
    const/4 v4, 0x0
    invoke-virtual {v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :done

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v7, -0x1
    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v5, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v4}, Landroid/view/View;->bringToFront()V
    sput-object v4, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;

    # grid
    const-string v6, "notes_grid"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :grid_done
    check-cast v6, Landroid/widget/LinearLayout;
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->grid:Landroid/widget/LinearLayout;

    :grid_done
    const-string v6, "notes_list_scroll"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->listScroll:Landroid/view/View;

    const-string v6, "notes_editor"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->editor:Landroid/view/View;

    const-string v6, "notes_editor_title"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :title_done
    check-cast v6, Landroid/widget/EditText;
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :title_done
    const-string v6, "notes_editor_body"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :body_done
    check-cast v6, Landroid/widget/EditText;
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    invoke-virtual {v6, v9}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :body_done
    const-string v6, "notes_todo"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :todo_done
    check-cast v6, Landroid/widget/LinearLayout;
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;

    :todo_done
    const-string v6, "notes_todo_scroll"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->todoScroll:Landroid/view/View;

    const-string v6, "notes_empty"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->emptyView:Landroid/view/View;

    const-string v6, "notes_todo_add"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :add_done
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :add_done
    const-string v6, "notes_top_bar"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    sput-object v6, Lde/telekom/epub/ui/activities/NotesPage;->topBar:Landroid/view/View;

    # top bar and header buttons
    const-string v6, "notes_note_box"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :box_done
    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :box_done
    const-string v6, "notes_new_check"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :nc_done
    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :nc_done
    const-string v6, "notes_new_draw"
    invoke-static {p0, v4, v6}, Lde/telekom/epub/ui/activities/NotesPage;->child(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :nd_done
    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :nd_done
    # start on the list
    sget-object v6, Lde/telekom/epub/ui/activities/NotesPage;->editor:Landroid/view/View;
    if-eqz v6, :hide_done
    const/16 v7, 0x8
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    :hide_done
    sget-object v6, Lde/telekom/epub/ui/activities/NotesPage;->listScroll:Landroid/view/View;
    if-eqz v6, :show_done
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    :show_done

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideHeaderButtons()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->load()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V

    :done
    return-void
.end method

.method private static setupHeaderButtons()V
    .locals 5

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "home_activity_notes_back"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :back_done
    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->headerBack:Landroid/view/View;
    if-eqz v3, :back_done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :back_done
    const-string v3, "home_activity_notes_delete"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :del_done
    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->headerDelete:Landroid/view/View;
    if-eqz v3, :del_done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :del_done
    const-string v3, "home_activity_notes_clear"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :clear_done
    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->headerClear:Landroid/view/View;
    if-eqz v3, :clear_done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :clear_done
    :done
    return-void
.end method

.method private static showHeaderButtons()V
    .locals 6

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerBack:Landroid/view/View;
    if-eqz v0, :back_done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    # Left padding 12dp when the back button is shown, same as the reader header.
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/View;
    if-eqz v2, :back_done
    check-cast v1, Landroid/view/View;
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v2, :back_done
    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x41400000    # 12.0f
    mul-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I
    move-result v3
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I
    move-result v4
    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I
    move-result v5
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    :back_done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerDelete:Landroid/view/View;
    if-eqz v0, :del_done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :del_done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerClear:Landroid/view/View;
    if-eqz v0, :clear_done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :clear_done
    return-void
.end method

.method private static hideHeaderButtons()V
    .locals 6

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerBack:Landroid/view/View;
    if-eqz v0, :back_done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    # Left padding 20dp when there is no back button.
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/View;
    if-eqz v2, :back_done
    check-cast v1, Landroid/view/View;
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v2, :back_done
    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x41a00000    # 20.0f
    mul-float/2addr v2, v3
    invoke-static {v2}, Ljava/lang/Math;->round(F)I
    move-result v2
    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I
    move-result v3
    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I
    move-result v4
    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I
    move-result v5
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    :back_done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerDelete:Landroid/view/View;
    if-eqz v0, :del_done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :del_done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerClear:Landroid/view/View;
    if-eqz v0, :clear_done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :clear_done
    return-void
.end method

.method public static hide()V
    .locals 8

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->cancelDirty()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveEditor()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeDraw()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideKeyboard()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideHeaderButtons()V

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->host:Landroid/view/ViewGroup;
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;

    # Remove the tracked page from the parent that currently holds it.
    if-eqz v1, :check_host
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :check_host
    check-cast v2, Landroid/view/ViewGroup;
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :check_host
    if-eqz v0, :find_stale
    if-eqz v1, :find_stale
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :find_stale
    # Also drop a stale notes page still attached to this content area.
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v2, :cleared
    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v4
    const-string v5, "home_activity_content_area"
    const-string v6, "id"
    invoke-virtual {v3, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :cleared
    invoke-virtual {v2, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :cleared
    const-string v6, "notes_page_root"
    const-string v7, "id"
    invoke-virtual {v3, v6, v7, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v6
    if-eqz v6, :cleared
    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v6
    if-eqz v6, :cleared
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v7
    instance-of v0, v7, Landroid/view/ViewGroup;
    if-eqz v0, :cleared
    check-cast v7, Landroid/view/ViewGroup;
    invoke-virtual {v7, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cleared
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->host:Landroid/view/ViewGroup;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->self:Lde/telekom/epub/ui/activities/NotesPage;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->grid:Landroid/widget/LinearLayout;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->listScroll:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->editor:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoScroll:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->emptyView:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerBack:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerDelete:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->headerClear:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawId:Ljava/lang/String;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawImage:Ljava/lang/String;
    const/4 v1, 0x0
    sput v1, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    sput-boolean v1, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    sput-boolean v1, Lde/telekom/epub/ui/activities/NotesPage;->loading:Z
    sput v1, Lde/telekom/epub/ui/activities/NotesPage;->dialogAction:I
    const/4 v1, 0x1
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V
    return-void
.end method

.method private static load()V
    .locals 12

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    new-instance v1, Ljava/io/File;
    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "notes.dat"
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->exists()Z
    move-result v2
    if-eqz v2, :done

    :try_start
    new-instance v2, Ljava/io/RandomAccessFile;
    const-string v3, "r"
    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J
    move-result-wide v3
    long-to-int v3, v3
    if-lez v3, :close
    new-array v4, v3, [B
    invoke-virtual {v2, v4}, Ljava/io/RandomAccessFile;->readFully([B)V
    new-instance v5, Ljava/lang/String;
    const-string v6, "UTF-8"
    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    const-string v6, "\u001e"
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5

    const/4 v6, 0x0

    :rec_loop
    array-length v7, v5
    if-ge v6, v7, :close
    aget-object v7, v5, v6
    const-string v8, "\u001f"
    const/4 v9, -0x1
    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v7
    array-length v8, v7
    const/4 v10, 0x6
    if-lt v8, v10, :rec_next
    sget-object v8, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :rec_next
    add-int/lit8 v6, v6, 0x1
    goto :rec_loop

    :close
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :done

    :done
    return-void
.end method

.method private static saveFile()V
    .locals 10

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v1, :done

    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const/4 v3, 0x0

    :rec_loop
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ge v3, v4, :write
    if-lez v3, :no_sep
    const/16 v4, 0x1e
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :no_sep
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [Ljava/lang/String;
    const/4 v5, 0x0

    :f_loop
    array-length v6, v4
    if-ge v5, v6, :f_done
    if-lez v5, :f_no_sep
    const/16 v6, 0x1f
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :f_no_sep
    aget-object v6, v4, v5
    if-eqz v6, :f_null
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :f_null
    add-int/lit8 v5, v5, 0x1
    goto :f_loop

    :f_done
    add-int/lit8 v3, v3, 0x1
    goto :rec_loop

    :write
    :try_start
    new-instance v4, Ljava/io/File;
    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v5
    const-string v6, "notes.dat.tmp"
    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v5, Ljava/io/FileOutputStream;
    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const-string v7, "UTF-8"
    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    new-instance v5, Ljava/io/File;
    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v6
    const-string v7, "notes.dat"
    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :done

    :done
    return-void
.end method

.method private static indexOf(Ljava/lang/String;)I
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v0, :missing
    if-eqz p0, :missing

    const/4 v1, 0x0

    :loop
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :missing
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/String;
    const/4 v3, 0x0
    aget-object v3, v2, v3
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :next
    return v1

    :next
    add-int/lit8 v1, v1, 0x1
    goto :loop

    :missing
    const/4 v0, -0x1
    return v0
.end method

.method private static rebuild()V
    .locals 11

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->emptyView:Landroid/view/View;
    if-eqz v0, :empty_done
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v1, :empty_show
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v1
    if-eqz v1, :empty_show
    const/16 v2, 0x8
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    goto :empty_done

    :empty_show
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :empty_done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->grid:Landroid/widget/LinearLayout;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v1, :done
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lez v2, :done

    const/4 v3, 0x0
    const/4 v4, 0x0

    :loop
    if-ge v3, v2, :pad
    rem-int/lit8 v5, v3, 0x3
    if-nez v5, :have_row
    new-instance v4, Landroid/widget/LinearLayout;
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/high16 v5, 0x40400000    # 3.0f
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setWeightSum(F)V
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :have_row
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, [Ljava/lang/String;
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NotesPage;->card([Ljava/lang/String;)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :next
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v7, 0x0
    const/4 v8, -0x2
    const/high16 v9, 0x3f800000    # 1.0f
    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/high16 v7, 0x40800000    # 4.0f
    invoke-static {v7}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v7
    invoke-virtual {v6, v7, v7, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
    invoke-virtual {v4, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop

    :pad
    rem-int/lit8 v5, v2, 0x3
    if-nez v5, :done

    :pad_loop
    const/4 v6, 0x3
    if-ge v5, v6, :done
    new-instance v6, Landroid/view/View;
    sget-object v7, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v8, 0x0
    const/4 v9, -0x1
    const/high16 v10, 0x3f800000    # 1.0f
    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v4, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v5, v5, 0x1
    goto :pad_loop

    :done
    return-void
.end method

.method private static card([Ljava/lang/String;)Landroid/view/View;
    .locals 12

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :null

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "notes_box"
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->dr(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-eqz v2, :no_bg
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :no_bg
    const/high16 v2, 0x41000000    # 8.0f
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v2
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V
    const/high16 v2, 0x42f00000    # 120.0f
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v2
    invoke-virtual {v1, v2}, Landroid/view/View;->setMinimumHeight(I)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    const/4 v2, 0x0
    aget-object v3, p0, v2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
    const-string v5, "open:"
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x1
    aget-object v4, p0, v2
    const/4 v2, 0x2
    aget-object v5, p0, v2
    const/4 v2, 0x3
    aget-object v6, p0, v2
    const/4 v2, 0x4
    aget-object v7, p0, v2
    const/4 v2, 0x5
    aget-object v8, p0, v2
    if-eqz v8, :null

    const-string v2, "D"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :text_card

    # drawing card
    new-instance v2, Ljava/io/File;
    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v9
    invoke-direct {v2, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v9
    invoke-static {v9}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v9
    if-eqz v9, :null
    new-instance v10, Landroid/widget/ImageView;
    invoke-direct {v10, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    sget-object v11, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -0x1
    const/high16 v9, 0x42c80000    # 100.0f
    invoke-static {v9}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v9
    invoke-direct {v11, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v10, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-object v1

    :text_card
    # title
    invoke-virtual {v5}, Ljava/lang/String;->length()I
    move-result v2
    if-eqz v2, :title_done
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41600000    # 14.0f
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const v9, -0x1000000
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/4 v9, 0x1
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setMaxLines(I)V
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :title_done
    const-string v2, "C"
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :body_card

    # checklist rows, at most five
    const-string v2, "\n"
    invoke-virtual {v6, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0x0

    :row_loop
    array-length v9, v6
    if-ge v2, v9, :return_card
    aget-object v9, v6, v2
    invoke-virtual {v9}, Ljava/lang/String;->length()I
    move-result v10
    if-eqz v10, :row_next
    invoke-static {v3, v9, v7, v2}, Lde/telekom/epub/ui/activities/NotesPage;->checkLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    move-result-object v9
    if-eqz v9, :row_next
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v11, -0x1
    const/4 v0, -0x2
    invoke-direct {v10, v11, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v1, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :row_next
    add-int/lit8 v2, v2, 0x1
    goto :row_loop

    :body_card
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;
    move-result-object v9
    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v9, 0x41400000    # 12.0f
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V
    const v9, -0x1000000
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v9, 0x6
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setMaxLines(I)V
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :return_card
    return-object v1

    :null
    const/4 v0, 0x0
    return-object v0
.end method

.method private static checkLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 8

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :null

    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    # "[ ] item" or "[x] item"
    const-string v2, "[ ] "
    if-eqz p2, :box_done
    invoke-virtual {p2}, Ljava/lang/String;->length()I
    move-result v3
    if-le v3, p3, :box_done
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v4, 0x31
    if-ne v3, v4, :box_done
    const-string v2, "[x] "

    :box_done
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V
    const/high16 v2, 0x41400000    # 12.0f
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V
    const v2, -0x1000000
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V
    const/high16 v2, 0x40000000    # 2.0f
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v2
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "tick:"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, ":"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v1

    :null
    const/4 v0, 0x0
    return-object v0
.end method

.method private static openEditor(Ljava/lang/String;I)V
    .locals 10

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->editor:Landroid/view/View;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->listScroll:Landroid/view/View;
    if-eqz v1, :done

    # A drawing card must open the drawing editor, never the text editor.
    if-eqz p0, :not_draw
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v2
    if-ltz v2, :not_draw
    sget-object v3, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, [Ljava/lang/String;
    const/4 v4, 0x1
    aget-object v4, v3, v4
    const-string v5, "D"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :not_draw
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NotesPage;->openDraw(Ljava/lang/String;)V
    return-void

    :not_draw
    const/4 v2, 0x1
    sput-boolean v2, Lde/telekom/epub/ui/activities/NotesPage;->loading:Z
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    const/4 v2, 0x0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1
    sput-boolean v2, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->topBar:Landroid/view/View;
    if-eqz v2, :bar_hidden
    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :bar_hidden
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->showHeaderButtons()V
    sput p1, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    sput-object p0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    const-string v2, ""
    sput-object v2, Lde/telekom/epub/ui/activities/NotesPage;->curFlags:Ljava/lang/String;

    const-string v3, ""

    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    if-eqz v2, :title_reset
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :title_reset
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v2, :body_reset
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :body_reset
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v2, :todo_reset
    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    const/4 v5, 0x0
    if-eqz v4, :todo_detach
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :todo_detach
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V
    if-eqz v4, :todo_reset
    if-eqz v5, :todo_add_lp
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    goto :todo_reset

    :todo_add_lp
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :todo_reset
    if-eqz p0, :apply

    invoke-static {p0}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v3
    if-ltz v3, :apply

    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, [Ljava/lang/String;

    const/4 v4, 0x1
    aget-object v4, v3, v4
    const-string v5, "C"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :text_kind
    const/4 v4, 0x1
    sput v4, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    goto :kind_set

    :text_kind
    const/4 v4, 0x0
    sput v4, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I

    :kind_set
    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    if-eqz v4, :title_set
    const/4 v5, 0x2
    aget-object v5, v3, v5
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :title_set
    sget v4, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    if-nez v4, :fill_check

    const/4 v4, 0x3
    aget-object v4, v3, v4
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v5, :fill_done
    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;
    move-result-object v6
    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    goto :fill_done

    :fill_check
    const/4 v4, 0x4
    aget-object v5, v3, v4
    sput-object v5, Lde/telekom/epub/ui/activities/NotesPage;->curFlags:Ljava/lang/String;
    const/4 v4, 0x3
    aget-object v4, v3, v4
    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/NotesPage;->fillTodo(Ljava/lang/String;Ljava/lang/String;)V

    :fill_done
    :apply
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->applyTodo()V

    # a new checklist starts with one empty row
    sget v4, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    if-eqz v4, :after_todo
    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v4, :after_todo
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v4
    const/4 v5, 0x1
    if-gt v4, v5, :after_todo
    const-string v4, ""
    const/4 v5, 0x0
    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/NotesPage;->addTodoRow(Ljava/lang/String;Z)V

    :after_todo
    const/4 v2, 0x0
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V
    const/4 v2, 0x0
    sput-boolean v2, Lde/telekom/epub/ui/activities/NotesPage;->loading:Z

    :done
    return-void
.end method

.method private static applyTodo()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    if-eqz v0, :a1
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :a1
    sget v0, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    if-eqz v0, :text_mode

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v0, :c1
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :c1
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoScroll:Landroid/view/View;
    if-eqz v0, :c2
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :c2
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v0, :c3
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :c3
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    if-eqz v0, :done
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    goto :done

    :text_mode
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v0, :t1
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :t1
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoScroll:Landroid/view/View;
    if-eqz v0, :t2
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :t2
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v0, :t3
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :t3
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    if-eqz v0, :done
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method


.method private static addTodoRow(Ljava/lang/String;Z)V
    .locals 10

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v1, :done

    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v3, 0x10
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v3, Landroid/widget/CheckBox;
    invoke-direct {v3, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V
    const-string v4, "notes_checkbox"
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->dr(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    if-eqz v4, :no_check_bg
    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    :no_check_bg
    invoke-virtual {v3, p1}, Landroid/widget/CheckBox;->setChecked(Z)V
    const-string v4, "todo_check"
    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x41e80000    # 29.0f
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v5
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/EditText;
    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    if-eqz p1, :text_ok
    const-string v4, ""
    goto :text_set

    :text_ok
    move-object v4, p0

    :text_set
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V
    const-string v4, "notes_item_hint"
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->str(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    const/high16 v4, 0x41b00000    # 22.0f
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextSize(F)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V
    const/4 v4, 0x0
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V
    const-string v4, "todo_text"
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v5, 0x0
    const/4 v6, -0x2
    const/high16 v7, 0x3f800000    # 1.0f
    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/ImageView;
    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const-string v4, "ic_notes_remove"
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->dr(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    move-result-object v4
    if-eqz v4, :no_del_icon
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :no_del_icon
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    const-string v4, "todo_delete"
    invoke-virtual {v3, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v4
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;
    const/high16 v5, 0x42200000    # 40.0f
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v5
    const/4 v6, -0x2
    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    # divider below this row, before the next row or the add button
    new-instance v7, Landroid/view/View;
    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/high16 v4, 0x40000000    # 25% black
    invoke-virtual {v7, v4}, Landroid/view/View;->setBackgroundColor(I)V
    const-string v4, "todo_divider"
    invoke-virtual {v7, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/high16 v5, 0x3f800000    # 1.0f
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v5
    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/high16 v4, 0x41e80000    # 29.0f
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v4
    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I
    const/high16 v4, 0x42200000    # 40.0f
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v4
    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I
    const/high16 v4, 0x40c00000    # 6.0f
    invoke-static {v4}, Lde/telekom/epub/ui/activities/NotesPage;->dp(F)I
    move-result v4
    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    sget-object v6, Lde/telekom/epub/ui/activities/NotesPage;->addRow:Landroid/view/View;
    if-eqz v6, :append
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I
    move-result v6
    if-ltz v6, :append
    invoke-virtual {v1, v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    add-int/lit8 v9, v6, 0x1
    invoke-virtual {v1, v7, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    goto :done

    :append
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :done
    return-void
.end method

.method private static collectTodo()V
    .locals 9

    const-string v0, ""
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBody:Ljava/lang/String;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoFlags:Ljava/lang/String;
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBox:Landroid/widget/LinearLayout;
    if-eqz v0, :done

    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v3
    const/4 v4, 0x0

    :loop
    if-ge v4, v3, :finish
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    instance-of v6, v5, Landroid/view/ViewGroup;
    if-eqz v6, :next
    check-cast v5, Landroid/view/ViewGroup;
    const/4 v6, 0x0
    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    const/4 v7, 0x1
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    instance-of v8, v7, Landroid/widget/EditText;
    if-eqz v8, :next
    check-cast v7, Landroid/widget/EditText;
    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v8
    if-eqz v8, :next
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I
    move-result v8
    if-lez v8, :no_sep
    const/16 v8, 0xa
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :no_sep
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v7, 0x30
    instance-of v8, v6, Landroid/widget/CheckBox;
    if-eqz v8, :flag
    check-cast v6, Landroid/widget/CheckBox;
    invoke-virtual {v6}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v8
    if-eqz v8, :flag
    const/16 v7, 0x31

    :flag
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop

    :finish
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoBody:Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->todoFlags:Ljava/lang/String;

    :done
    return-void
.end method

.method private static toggleTick(Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x5
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/16 v1, 0x3a
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v2
    if-ltz v2, :done
    const/4 v3, 0x0
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v5
    if-ltz v5, :done
    sget-object v6, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, [Ljava/lang/String;
    const/4 v0, 0x4
    aget-object v1, v6, v0
    if-nez v1, :pad_ok
    const-string v1, ""

    :pad_ok
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :pad
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-gt v2, v4, :set
    const/16 v2, 0x30
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :pad

    :set
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v2
    const/16 v3, 0x31
    if-ne v2, v3, :off
    const/16 v2, 0x31
    goto :put

    :off
    const/16 v2, 0x30

    :put
    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x4
    aput-object v0, v6, v1
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V

    :done
    return-void
.end method

.method private static toggleKind()V
    .locals 7

    sget v0, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    if-nez v0, :to_check

    # checklist to text
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->collectTodo()V
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v0, :set_text
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->todoBody:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :set_text
    const/4 v0, 0x0
    sput v0, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    goto :go

    :to_check
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v0, :clear_todo
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NotesPage;->fillTodo(Ljava/lang/String;Ljava/lang/String;)V

    :clear_todo
    const/4 v0, 0x1
    sput v0, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I

    :go
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->applyTodo()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->markDirty()V
    return-void
.end method


.method private static saveEditor()V
    .locals 14

    sget-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->loading:Z
    if-nez v0, :done
    sget-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    if-eqz v0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->cancelDirty()V

    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->titleEdit:Landroid/widget/EditText;
    if-eqz v1, :no_title
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    goto :title_ok

    :no_title
    const-string v1, ""

    :title_ok
    sget v2, Lde/telekom/epub/ui/activities/NotesPage;->curKind:I
    if-nez v2, :check_save

    # text note
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->bodyEdit:Landroid/widget/EditText;
    if-eqz v2, :empty_text
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Landroid/text/Html;->escapeHtml(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v5
    goto :text_ready

    :empty_text
    const-string v4, ""
    const-string v5, ""

    :text_ready
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v6
    if-nez v6, :save_text
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v6
    if-eqz v6, :discard

    :save_text
    const-string v6, "T"
    const-string v7, ""
    const-string v8, ""
    move-object v4, v5
    goto :store

    :check_save
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->collectTodo()V
    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->todoBody:Ljava/lang/String;
    sget-object v7, Lde/telekom/epub/ui/activities/NotesPage;->todoFlags:Ljava/lang/String;
    const-string v5, ""
    const-string v8, ""
    const-string v6, "C"
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v9
    if-nez v9, :store
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v9
    if-eqz v9, :discard

    :store
    sget-object v9, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    if-eqz v9, :create
    invoke-static {v9}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v10
    if-ltz v10, :create

    sget-object v11, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v11
    check-cast v11, [Ljava/lang/String;
    const/4 v12, 0x1
    aput-object v6, v11, v12
    const/4 v12, 0x2
    aput-object v1, v11, v12
    const/4 v12, 0x3
    aput-object v4, v11, v12
    const/4 v12, 0x4
    aput-object v7, v11, v12
    const/4 v12, 0x5
    aput-object v8, v11, v12
    sput-object v7, Lde/telekom/epub/ui/activities/NotesPage;->curFlags:Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V
    goto :done

    :create
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v12
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v9
    sput-object v9, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    const/4 v10, 0x6
    new-array v11, v10, [Ljava/lang/String;
    const/4 v10, 0x0
    aput-object v9, v11, v10
    const/4 v10, 0x1
    aput-object v6, v11, v10
    const/4 v10, 0x2
    aput-object v1, v11, v10
    const/4 v10, 0x3
    aput-object v4, v11, v10
    const/4 v10, 0x4
    aput-object v7, v11, v10
    const/4 v10, 0x5
    aput-object v8, v11, v10
    sget-object v10, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v10, :made
    const/4 v12, 0x0
    invoke-virtual {v10, v12, v11}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :made
    sput-object v7, Lde/telekom/epub/ui/activities/NotesPage;->curFlags:Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V
    goto :done

    :discard

    :done
    return-void
.end method

.method private static cancelDirty()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->handler:Landroid/os/Handler;
    if-eqz v0, :done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :done
    return-void
.end method

.method private static markDirty()V
    .locals 4

    sget-object v3, Lde/telekom/epub/ui/activities/NotesPage;->handler:Landroid/os/Handler;
    if-nez v3, :have
    new-instance v3, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->handler:Landroid/os/Handler;

    :have
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v2
    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    const-wide/16 v0, 0x320
    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method private static closeEditor()V
    .locals 3

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveEditor()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideKeyboard()V
    const/4 v0, 0x0
    sput-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->editor:Landroid/view/View;
    if-eqz v1, :e_done
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :e_done
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->topBar:Landroid/view/View;
    if-eqz v1, :bar_back
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :bar_back
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->listScroll:Landroid/view/View;
    if-eqz v1, :l_done
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :l_done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideHeaderButtons()V
    const/4 v0, 0x1
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V
    return-void
.end method

.method private static deleteNote()V
    .locals 6

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    if-eqz v0, :close
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-ltz v1, :close
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, [Ljava/lang/String;

    # remove the PNG of a drawing note
    const/4 v4, 0x1
    aget-object v4, v3, v4
    const-string v5, "D"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :remove
    const/4 v4, 0x5
    aget-object v4, v3, v4
    if-eqz v4, :remove
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v5, :remove
    new-instance v5, Ljava/io/File;
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v0
    invoke-direct {v5, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :remove
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V

    :close
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    sput-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->editing:Z
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->cancelDirty()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeDraw()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeEditor()V
    return-void
.end method

.method private static openDraw()V
    .locals 1

    const/4 v0, 0x0
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->openDraw(Ljava/lang/String;)V
    return-void
.end method

.method private static openDraw(Ljava/lang/String;)V
    .locals 12

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    if-nez v0, :done
    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    const/4 v3, 0x0
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->drawId:Ljava/lang/String;
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->drawImage:Ljava/lang/String;
    sput-object v3, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;

    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v2, Lde/telekom/epub/ui/activities/NoteDrawView;
    invoke-direct {v2, v0}, Lde/telekom/epub/ui/activities/NoteDrawView;-><init>(Landroid/content/Context;)V
    sput-object v2, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;

    # load an existing drawing
    if-eqz p0, :new_draw
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v3
    if-ltz v3, :new_draw
    sget-object v4, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, [Ljava/lang/String;
    const/4 v4, 0x1
    aget-object v4, v3, v4
    const-string v5, "D"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :new_draw
    const/4 v4, 0x5
    aget-object v4, v3, v4
    if-eqz v4, :new_draw
    new-instance v5, Ljava/io/File;
    invoke-virtual {v0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v6
    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v5
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    move-result-object v5
    if-eqz v5, :new_draw
    invoke-virtual {v2, v5}, Lde/telekom/epub/ui/activities/NoteDrawView;->setBaseBitmap(Landroid/graphics/Bitmap;)V
    sput-object p0, Lde/telekom/epub/ui/activities/NotesPage;->drawId:Ljava/lang/String;
    sput-object v4, Lde/telekom/epub/ui/activities/NotesPage;->drawImage:Ljava/lang/String;
    sput-object p0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;

    :new_draw
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, -0x1
    const/4 v5, 0x0
    const/high16 v6, 0x3f800000    # 1.0f
    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->pageView:Landroid/view/View;
    if-eqz v2, :added
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    instance-of v4, v3, Landroid/view/ViewGroup;
    if-eqz v4, :added
    check-cast v3, Landroid/view/ViewGroup;
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v3, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :added
    invoke-virtual {v1}, Landroid/view/View;->bringToFront()V
    sput-object v1, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->showHeaderButtons()V
    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->headerClear:Landroid/view/View;
    if-eqz v2, :clear_shown
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :clear_shown
    const/4 v2, 0x0
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V

    :done
    return-void
.end method

.method private static button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    new-instance v0, Landroid/widget/TextView;
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/high16 v1, 0x41600000    # 14.0f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V
    const v1, -0x1000000
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v1, 0x11
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->self()Lde/telekom/epub/ui/activities/NotesPage;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, 0x0
    const/4 v3, -0x1
    const/high16 v4, 0x3f800000    # 1.0f
    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static closeDraw()V
    .locals 3

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    if-eqz v0, :done
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :cleared
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cleared
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawId:Ljava/lang/String;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->drawImage:Ljava/lang/String;
    sput-object v0, Lde/telekom/epub/ui/activities/NotesPage;->curId:Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideKeyboard()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->hideHeaderButtons()V
    const/4 v0, 0x1
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->navVisible(Z)V

    :done
    return-void
.end method

.method private static clearDraw()V
    .locals 1

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
    if-eqz v0, :done
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NoteDrawView;->clear()V

    :done
    return-void
.end method

.method private static saveDraw()V
    .locals 12

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->canvas:Lde/telekom/epub/ui/activities/NoteDrawView;
    if-eqz v0, :close
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NoteDrawView;->hasChanges()Z
    move-result v1
    if-eqz v1, :close
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/NoteDrawView;->toBitmap()Landroid/graphics/Bitmap;
    move-result-object v1
    if-eqz v1, :close

    sget-object v2, Lde/telekom/epub/ui/activities/NotesPage;->drawImage:Ljava/lang/String;
    if-nez v2, :have_name
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "d_"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, ".png"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2

    :have_name
    :try_start
    new-instance v4, Ljava/io/File;
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    invoke-virtual {v5}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;
    move-result-object v5
    invoke-direct {v4, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v5, Ljava/io/FileOutputStream;
    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v7, 0x64
    invoke-virtual {v1, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    move-result v6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    if-eqz v6, :close
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :close

    sget-object v3, Lde/telekom/epub/ui/activities/NotesPage;->drawId:Ljava/lang/String;
    if-eqz v3, :create
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v4
    if-ltz v4, :create
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, [Ljava/lang/String;
    const/4 v6, 0x1
    const-string v7, "D"
    aput-object v7, v5, v6
    const/4 v6, 0x5
    aput-object v2, v5, v6
    goto :save

    :create
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x6
    new-array v4, v4, [Ljava/lang/String;
    const/4 v5, 0x0
    aput-object v3, v4, v5
    const/4 v5, 0x1
    const-string v6, "D"
    aput-object v6, v4, v5
    const/4 v5, 0x2
    const-string v6, ""
    aput-object v6, v4, v5
    const/4 v5, 0x3
    aput-object v6, v4, v5
    const/4 v5, 0x4
    aput-object v6, v4, v5
    const/4 v5, 0x5
    aput-object v2, v4, v5
    sget-object v5, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    if-eqz v5, :save
    const/4 v6, 0x0
    invoke-virtual {v5, v6, v4}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :save
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->rebuild()V

    :close
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeDraw()V
    return-void
.end method

# Shows or hides the launcher bottom navigation bar (home_activity_bottom_nav).
.method private static navVisible(Z)V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/NotesPage;->act:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "home_activity_bottom_nav"
    invoke-static {v1, v3, v2}, Lde/telekom/epub/ui/activities/NotesPage;->rid(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-eqz v1, :done

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done

    const/16 v2, 0x8
    if-eqz p0, :set
    const/4 v2, 0x0

    :set
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :done
    check-cast v0, Ljava/lang/String;

    const-string v1, "tick:"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :not_tick
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NotesPage;->toggleTick(Ljava/lang/String;)V
    return-void

    :not_tick

    const-string v1, "new_text"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_check
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/NotesPage;->openEditor(Ljava/lang/String;I)V
    return-void

    :k_check
    const-string v1, "new_check"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_draw
    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/NotesPage;->openEditor(Ljava/lang/String;I)V
    return-void

    :k_draw
    const-string v1, "new_draw"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_back
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->openDraw()V
    return-void

    :k_back
    const-string v1, "back"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_delete
    sget-object v1, Lde/telekom/epub/ui/activities/NotesPage;->drawOverlay:Landroid/view/View;
    if-eqz v1, :k_back_editor
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveDraw()V
    return-void

    :k_back_editor
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->closeEditor()V
    return-void

    :k_delete
    const-string v1, "delete"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_mode
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->confirmDelete()V
    return-void

    :k_mode
    const-string v1, "mode_check"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_add
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->toggleKind()V
    return-void

    :k_add
    const-string v1, "add_row"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_todo_delete
    const-string v1, ""
    const/4 v2, 0x0
    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/NotesPage;->addTodoRow(Ljava/lang/String;Z)V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->focusLastTodo()V
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->markDirty()V
    return-void

    :k_todo_delete
    const-string v1, "todo_delete"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_draw_cancel
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :k_draw_cancel
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :k_draw_cancel
    check-cast v2, Landroid/view/ViewGroup;
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v3
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    if-ltz v3, :rm_done
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    if-ge v3, v4, :rm_done
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :rm_done
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v4
    const-string v5, "todo_divider"
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :rm_done
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeViewAt(I)V

    :rm_done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->markDirty()V
    return-void

    :k_draw_cancel
    const-string v1, "draw_cancel"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_draw_clear
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->confirmDiscardDraw()V
    return-void

    :k_draw_clear
    const-string v1, "draw_clear"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_draw_delete
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->clearDraw()V
    return-void

    :k_draw_delete
    const-string v1, "draw_delete"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_draw_save
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->confirmDelete()V
    return-void

    :k_draw_save
    const-string v1, "draw_save"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k_open_note
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveDraw()V
    return-void

    :k_open_note
    const-string v1, "open:"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :done
    const/4 v1, 0x5
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/NotesPage;->openEditor(Ljava/lang/String;I)V

    :done
    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 9

    if-eqz p1, :done
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :editor_tick
    check-cast v0, Ljava/lang/String;
    const-string v1, "todo_check"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :editor_tick
    const-string v1, "tick:"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :editor_tick

    const/4 v1, 0x5
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const/16 v1, 0x3a
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v2
    if-ltz v2, :done
    const/4 v3, 0x0
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    invoke-static {v3}, Lde/telekom/epub/ui/activities/NotesPage;->indexOf(Ljava/lang/String;)I
    move-result v5
    if-ltz v5, :done
    sget-object v6, Lde/telekom/epub/ui/activities/NotesPage;->notes:Ljava/util/ArrayList;
    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, [Ljava/lang/String;
    const/4 v7, 0x4
    aget-object v7, v6, v7
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :pad
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v7
    if-le v7, v4, :set
    const/16 v7, 0x30
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :pad

    :set
    const/16 v7, 0x30
    if-eqz p2, :checked
    const/16 v7, 0x31

    :checked
    invoke-virtual {v0, v4, v7}, Ljava/lang/StringBuilder;->setCharAt(IC)V
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v7, 0x4
    aput-object v0, v6, v7
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveFile()V
    return-void

    :editor_tick
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->markDirty()V

    :done
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    sget-boolean v0, Lde/telekom/epub/ui/activities/NotesPage;->loading:Z
    if-nez v0, :done
    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->markDirty()V

    :done
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public run()V
    .locals 0

    invoke-static {}, Lde/telekom/epub/ui/activities/NotesPage;->saveEditor()V
    return-void
.end method
