.class Lde/telekom/epub/ui/activities/FilesHeader$1;
.super Ljava/lang/Object;
.source "FilesHeader.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/FilesHeader;->attachPill(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$pill:Landroid/widget/TextView;

.field final synthetic val$wrap:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$wrap:Landroid/view/View;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$pill:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    .line 118
    # getter for: Lde/telekom/epub/ui/activities/FilesHeader;->updatingText:Z
    invoke-static {}, Lde/telekom/epub/ui/activities/FilesHeader;->access$000()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 119
    :cond_7
    if-nez p1, :cond_c

    const-string p1, ""

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_10
    # setter for: Lde/telekom/epub/ui/activities/FilesHeader;->fullPath:Ljava/lang/String;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/FilesHeader;->access$102(Ljava/lang/String;)Ljava/lang/String;

    .line 120
    iget-object p1, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$wrap:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/FilesHeader$1;->val$pill:Landroid/widget/TextView;

    # invokes: Lde/telekom/epub/ui/activities/FilesHeader;->scheduleApply(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V
    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/FilesHeader;->access$200(Landroid/app/Activity;Landroid/view/View;Landroid/widget/TextView;)V

    .line 121
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 110
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 114
    return-void
.end method
