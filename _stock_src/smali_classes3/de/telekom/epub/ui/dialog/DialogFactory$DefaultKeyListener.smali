.class public Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultKeyListener"
.end annotation


# instance fields
.field private final clickListener:Landroid/content/DialogInterface$OnClickListener;

.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/DialogInterface$OnClickListener;Landroid/content/Context;)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 141
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eq p2, v1, :cond_0

    const/4 v1, 0x3

    if-ne p2, v1, :cond_3

    .line 148
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_3

    .line 149
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;->context:Landroid/content/Context;

    instance-of p2, p2, Lde/telekom/epub/ui/activities/LoginActivity;

    if-eqz p2, :cond_1

    return v0

    .line 152
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {p2, p1, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    .line 154
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DialogFactory$DefaultKeyListener;->context:Landroid/content/Context;

    instance-of p2, p1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    if-eqz p2, :cond_2

    .line 155
    check-cast p1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    :cond_2
    return p3

    :cond_3
    return v0
.end method
