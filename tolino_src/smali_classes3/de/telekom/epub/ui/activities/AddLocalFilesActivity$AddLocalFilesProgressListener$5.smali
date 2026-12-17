.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

.field final synthetic val$dialogMessage:Ljava/lang/StringBuilder;

.field final synthetic val$dialogTitle:Ljava/lang/String;

.field final synthetic val$finalDialogImage:I

.field final synthetic val$finalNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$finalNegativeButtonText:Ljava/lang/String;

.field final synthetic val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$finalPositiveButtonText:Ljava/lang/String;

.field final synthetic val$isTwoButtonDialog:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;ZLjava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;I)V
    .locals 0

    .line 215
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$isTwoButtonDialog:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogTitle:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$dialogMessage:Ljava/lang/StringBuilder;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonText:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalPositiveButtonListener:Landroid/content/DialogInterface$OnClickListener;

    iput-object p7, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonText:Ljava/lang/String;

    iput-object p8, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalNegativeButtonListener:Landroid/content/DialogInterface$OnClickListener;

    iput p9, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->val$finalDialogImage:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$5;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method
