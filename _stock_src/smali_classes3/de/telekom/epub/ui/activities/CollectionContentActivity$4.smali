.class Lde/telekom/epub/ui/activities/CollectionContentActivity$4;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 504
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$4;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 508
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$4;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    const v0, 0x2df0ca6

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->removeDialog(I)V

    return-void
.end method
