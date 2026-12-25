.class Lde/telekom/epub/ui/activities/NativeReaderActivity$12;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->doLookUp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$gen:I

.field final synthetic val$word:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1200
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->val$word:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1203
    nop

    .line 1205
    :try_start_6
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->val$word:Ljava/lang/String;

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/DictionaryStore;->lookup(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1206
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/DictionaryStore;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_21

    .line 1209
    goto :goto_2a

    .line 1207
    :catchall_21
    move-exception v1

    .line 1208
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "dictionary lookup failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    .line 1210
    :goto_2a
    nop

    .line 1211
    nop

    .line 1212
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$12;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->main:Landroid/os/Handler;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$4100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity$12$1;-><init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$12;Ljava/util/List;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1231
    return-void
.end method
