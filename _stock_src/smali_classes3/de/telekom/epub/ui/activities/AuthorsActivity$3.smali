.class Lde/telekom/epub/ui/activities/AuthorsActivity$3;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$PagingViewController;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPositionForLetter(Ljava/lang/Character;)I
    .locals 7

    .line 362
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPositionForLetter(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorsActivity;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->getContentList()Ljava/util/List;

    move-result-object v0

    .line 364
    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->getNumericValue(C)I

    move-result p1

    .line 366
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanAuthor;

    .line 367
    iget-object v3, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-static {v3, v2}, Lde/telekom/epub/ui/activities/AuthorsActivity;->access$1000(Lde/telekom/epub/ui/activities/AuthorsActivity;Lde/telekom/epub/business/beans/BeanAuthor;)Ljava/lang/Character;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 369
    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v4

    const/4 v5, 0x0

    const-string v6, "#"

    invoke-virtual {v6, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_0

    .line 370
    invoke-virtual {v3}, Ljava/lang/Character;->charValue()C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->getNumericValue(C)I

    move-result v3

    if-gt p1, v3, :cond_0

    .line 371
    invoke-interface {v0, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 375
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method
