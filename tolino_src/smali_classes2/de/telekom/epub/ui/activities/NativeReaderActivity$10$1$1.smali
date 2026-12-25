.class Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

.field final synthetic val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1085
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1087
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    iget v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$px:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->val$py:I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->pointNearBox(IILde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)Z
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$3900(IILde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;)Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_4b

    .line 1088
    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1089
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    iget v1, v1, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x0:I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    iget v2, v2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y0:I

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    iget v3, v3, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->x1:I

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    iget v4, v4, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->y1:I

    filled-new-array {v1, v2, v3, v4}, [I

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1090
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->this$2:Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$10;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/NativeReaderActivity$10;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$10$1$1;->val$w:Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;->word:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applySelection(Ljava/lang/String;Ljava/util/List;)V
    invoke-static {v1, v2, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4000(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Ljava/util/List;)V

    .line 1091
    return-void

    .line 1087
    :cond_4b
    :goto_4b
    return-void
.end method
