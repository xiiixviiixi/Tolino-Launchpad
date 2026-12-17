.class Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;
.super Ljava/lang/Object;
.source "BookmarksActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookmarksActivity$2;I)V
    .locals 0

    .line 108
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    iput p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 112
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    iget-object p1, p1, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->val$bookmarks:Ljava/util/List;

    iget p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->val$position:I

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 113
    invoke-static {}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getInstance()Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    move-result-object p1

    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    iget-object p2, p2, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->access$200(Lorg/readium/sdk/android/launcher/BookmarksActivity;)Lorg/readium/sdk/android/Container;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getName()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->val$bookmarks:Ljava/util/List;

    invoke-virtual {p1, p2, v0}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->setBookmarks(Ljava/lang/String;Ljava/util/List;)V

    .line 114
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$2$1;->this$1:Lorg/readium/sdk/android/launcher/BookmarksActivity$2;

    iget-object p1, p1, Lorg/readium/sdk/android/launcher/BookmarksActivity$2;->val$bookListAdapter:Lorg/readium/sdk/android/launcher/BookmarkListAdapter;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/BookmarkListAdapter;->notifyDataSetChanged()V

    return-void
.end method
