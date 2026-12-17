.class Lorg/readium/sdk/android/launcher/ContainerList$1;
.super Ljava/lang/Object;
.source "ContainerList.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/ContainerList;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/ContainerList;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ContainerList;Ljava/util/List;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->val$list:Ljava/util/List;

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

    .line 103
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->val$list:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 105
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "epubtest"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 107
    iget-object p3, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-static {p3}, Lorg/readium/sdk/android/launcher/ContainerList;->access$000(Lorg/readium/sdk/android/launcher/ContainerList;)Landroid/content/Context;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Select "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x0

    invoke-static {p3, p4, p5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p3

    invoke-virtual {p3}, Landroid/widget/Toast;->show()V

    .line 109
    iget-object p3, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    new-instance p4, Ljava/util/Stack;

    invoke-direct {p4}, Ljava/util/Stack;-><init>()V

    invoke-static {p3, p4}, Lorg/readium/sdk/android/launcher/ContainerList;->access$102(Lorg/readium/sdk/android/launcher/ContainerList;Ljava/util/Stack;)Ljava/util/Stack;

    .line 111
    iget-object p3, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-static {p3}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    const/4 p3, 0x0

    .line 112
    invoke-static {p2, p3, p3}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p2

    .line 113
    invoke-static {p3}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 115
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object p3

    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p3, p4, p2}, Lorg/readium/sdk/android/launcher/ContainerHolder;->put(Ljava/lang/Long;Lorg/readium/sdk/android/Container;)Lorg/readium/sdk/android/Container;

    .line 117
    new-instance p3, Landroid/content/Intent;

    iget-object p4, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-virtual {p4}, Lorg/readium/sdk/android/launcher/ContainerList;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    const-class p5, Lorg/readium/sdk/android/launcher/BookDataActivity;

    invoke-direct {p3, p4, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p4, 0x10000000

    .line 118
    invoke-virtual {p3, p4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string p4, "bookname"

    .line 119
    invoke-virtual {p3, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 120
    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getNativePtr()J

    move-result-wide p1

    const-string p4, "container_id"

    invoke-virtual {p3, p4, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 122
    new-instance p1, Lorg/readium/sdk/android/launcher/ContainerList$1$1;

    invoke-direct {p1, p0, p3}, Lorg/readium/sdk/android/launcher/ContainerList$1$1;-><init>(Lorg/readium/sdk/android/launcher/ContainerList$1;Landroid/content/Intent;)V

    .line 130
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/ContainerList$1;->this$0:Lorg/readium/sdk/android/launcher/ContainerList;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/ContainerList;->access$000(Lorg/readium/sdk/android/launcher/ContainerList;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p2, p3, p1}, Lorg/readium/sdk/android/launcher/ContainerList;->access$200(Lorg/readium/sdk/android/launcher/ContainerList;Landroid/content/Context;Lorg/readium/sdk/android/launcher/ContainerList$SdkErrorHandlerMessagesCompleted;)V

    return-void
.end method
