.class Lorg/readium/sdk/android/launcher/BookDataActivity$5;
.super Ljava/lang/Object;
.source "BookDataActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookDataActivity;->setListViewContent(Landroid/widget/ListView;[Ljava/lang/String;[Ljava/lang/Class;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

.field final synthetic val$classes:[Ljava/lang/Class;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookDataActivity;[Ljava/lang/Class;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->val$classes:[Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 208
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/BookDataActivity;->access$200(Lorg/readium/sdk/android/launcher/BookDataActivity;)Landroid/content/Context;

    move-result-object p2

    iget-object p4, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->val$classes:[Ljava/lang/Class;

    aget-object p3, p4, p3

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p2, 0x10000000

    .line 209
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 210
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/BookDataActivity;->access$300(Lorg/readium/sdk/android/launcher/BookDataActivity;)Lorg/readium/sdk/android/Container;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getName()Ljava/lang/String;

    move-result-object p2

    const-string p3, "bookname"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 211
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/BookDataActivity;->access$300(Lorg/readium/sdk/android/launcher/BookDataActivity;)Lorg/readium/sdk/android/Container;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide p2

    const-string p4, "container_id"

    invoke-virtual {p1, p4, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 213
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/BookDataActivity$5;->this$0:Lorg/readium/sdk/android/launcher/BookDataActivity;

    invoke-virtual {p2, p1}, Lorg/readium/sdk/android/launcher/BookDataActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
