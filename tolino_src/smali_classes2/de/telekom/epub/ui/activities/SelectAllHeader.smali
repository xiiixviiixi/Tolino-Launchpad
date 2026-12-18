.class public Lde/telekom/epub/ui/activities/SelectAllHeader;
.super Landroid/widget/LinearLayout;
.source "SelectAllHeader.java"

.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private cancelButton:Landroid/view/View;
.field private doneButton:Landroid/view/View;
.field private readyButton:Landroid/widget/Button;

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SelectAllHeader;->getContext()Landroid/content/Context;
    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SelectAllHeader;->getResources()Landroid/content/res/Resources;
    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "select_all_header_cancel"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/SelectAllHeader;->findViewById(I)Landroid/view/View;
    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->cancelButton:Landroid/view/View;

    const-string v3, "select_all_header_done"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/SelectAllHeader;->findViewById(I)Landroid/view/View;
    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;

    instance-of v3, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    if-eqz v3, :hide_buttons

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    const-string v3, "application_main_menu_button_ready"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;
    move-result-object v3

    instance-of v4, v3, Landroid/widget/Button;
    if-eqz v4, :hide_buttons

    check-cast v3, Landroid/widget/Button;
    iput-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->readyButton:Landroid/widget/Button;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->cancelButton:Landroid/view/View;
    if-eqz v3, :cancel_ready

    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cancel_ready
    iget-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;
    if-eqz v3, :done_ready

    invoke-virtual {v3, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done_ready
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SelectAllHeader;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :done

    :hide_buttons
    iget-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->cancelButton:Landroid/view/View;
    if-eqz v3, :hide_done

    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :hide_done
    iget-object v3, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;
    if-eqz v3, :done

    const/16 v4, 0x8
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    :done
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SelectAllHeader;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z
    move-result v1

    if-eqz v1, :skip_remove

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :skip_remove
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method

.method public onPreDraw()Z
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->readyButton:Landroid/widget/Button;
    if-eqz v0, :show

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;
    if-eqz v1, :show

    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z
    move-result v0

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z
    move-result v1

    if-eq v0, v1, :show

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;
    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    :show
    const/4 v0, 0x1
    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    if-eqz p1, :done

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->doneButton:Landroid/view/View;
    if-ne p1, v0, :check_cancel

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->readyButton:Landroid/widget/Button;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/widget/Button;->isEnabled()Z
    move-result v1

    if-eqz v1, :done

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z
    goto :done

    :check_cancel
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SelectAllHeader;->cancelButton:Landroid/view/View;
    if-ne p1, v0, :done

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SelectAllHeader;->getContext()Landroid/content/Context;
    move-result-object v0

    instance-of v1, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;
    if-eqz v1, :done

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    iget v1, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I
    const/16 v2, 0x8
    if-ne v1, v2, :finish

    const/16 v2, 0x9
    if-ne v1, v2, :finish

    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V
    goto :done

    :finish
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->finish()V

    :done
    return-void
.end method
