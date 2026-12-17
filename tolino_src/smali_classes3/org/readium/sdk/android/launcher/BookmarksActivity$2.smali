.class Lorg/readium/sdk/android/launcher/BookmarksActivity$2;
.super Ljava/lang/Object;
.source "BookmarksActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookmarksActivity;->setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

.field final synthetic val$bookListAdapter:Lorg/readium/sdk/android/launcher/BookmarkListAdapter;

.field final synthetic val$bookmarks:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;Ljava/util/List;Lorg/readium/sdk/android/launcher/BookmarkListAdapter;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->val$bookmarks:Ljava/util/List;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->val$bookListAdapter:Lorg/readium/sdk/android/launcher/BookmarkListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 104
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->access$000(Lorg/readium/sdk/android/launcher/BookmarksActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget p2, Lorg/readium/sdk/android/launcher/R$string;->bookmarks:I

    .line 105
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget p2, Lorg/readium/sdk/android/launcher/R$string;->delete_bookmark:I

    .line 106
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 p4, 0x0

    .line 107
    invoke-virtual {p1, p2, p4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;

    invoke-direct {p2, p0, p3}, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;-><init>(Lorg/readium/sdk/android/launcher/BookmarksActivity$2;I)V

    const p3, 0x104000a

    .line 108
    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method
