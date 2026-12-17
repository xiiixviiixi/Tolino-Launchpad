.class Lde/telekom/epub/business/service/ServiceHelper$1;
.super Ljava/lang/Object;
.source "ServiceHelper.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/service/ServiceHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/service/ServiceHelper;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/service/ServiceHelper;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/business/service/ServiceHelper$1;->this$0:Lde/telekom/epub/business/service/ServiceHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 52
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 54
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lde/telekom/epub/business/service/Request;

    .line 55
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper$1;->this$0:Lde/telekom/epub/business/service/ServiceHelper;

    invoke-static {v0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->access$000(Lde/telekom/epub/business/service/ServiceHelper;Lde/telekom/epub/business/service/Request;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
