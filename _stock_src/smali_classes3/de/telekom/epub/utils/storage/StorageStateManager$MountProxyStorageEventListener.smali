.class Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;
.super Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;
.source "StorageStateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/storage/StorageStateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MountProxyStorageEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/storage/StorageStateManager;


# direct methods
.method private constructor <init>(Lde/telekom/epub/utils/storage/StorageStateManager;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;->this$0:Lde/telekom/epub/utils/storage/StorageStateManager;

    invoke-direct {p0}, Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/utils/storage/StorageStateManager;Lde/telekom/epub/utils/storage/StorageStateManager$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/storage/StorageStateManager$MountProxyStorageEventListener;-><init>(Lde/telekom/epub/utils/storage/StorageStateManager;)V

    return-void
.end method


# virtual methods
.method protected onStorageStateChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-static {p1, p3}, Lde/telekom/epub/utils/storage/StorageStateManager;->access$000(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
