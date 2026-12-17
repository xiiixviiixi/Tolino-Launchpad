.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;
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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 210
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iget-object v0, v0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    const v1, 0x7f0e0496

    .line 211
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 212
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iget-object v0, v0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    const v1, 0x7f0e0495

    .line 213
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 214
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 215
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 216
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iget-object v0, v0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 218
    iget-object v1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;->this$1:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;

    iget-object v1, v1, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {v1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 219
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
