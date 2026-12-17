.class Lorg/readium/sdk/android/launcher/BookmarksActivity$3;
.super Ljava/lang/Object;
.source "BookmarksActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookmarksActivity;->initListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$3;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 127
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$3;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->finish()V

    return-void
.end method
