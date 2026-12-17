.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->updateCheckIsFinished(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

.field final synthetic val$dictionariesToUpdate:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;Ljava/util/List;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;->val$dictionariesToUpdate:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 196
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    iget-object v1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iget-object v1, v1, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;->val$dictionariesToUpdate:Ljava/util/List;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;-><init>(Landroid/app/Activity;Ljava/util/List;Z)V

    .line 198
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
