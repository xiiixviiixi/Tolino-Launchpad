.class public final Lde/telekom/epub/ui/activities/FilesPage$Dismiss;
.super Ljava/lang/Object;
.source "FilesPage.java"

.implements Landroid/content/DialogInterface$OnDismissListener;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {}, Lde/telekom/epub/ui/activities/FilesPage;->cleanupViewDialog()V
    return-void
.end method
