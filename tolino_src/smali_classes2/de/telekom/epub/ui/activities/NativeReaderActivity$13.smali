.class Lde/telekom/epub/ui/activities/NativeReaderActivity$13;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->addTranslateLanguageRow(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1224
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->val$gen:I

    iput-object p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1225
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$13;->val$text:Ljava/lang/String;

    const-string v2, "en"

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->switchTranslateTarget(ILjava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, v0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4800(Lde/telekom/epub/ui/activities/NativeReaderActivity;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
