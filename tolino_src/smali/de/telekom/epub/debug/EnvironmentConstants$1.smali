.class final Lde/telekom/epub/debug/EnvironmentConstants$1;
.super Ljava/lang/Thread;
.source "EnvironmentConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/EnvironmentConstants;->requestNewResellerConfig(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$resellerConfigCommand:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/debug/EnvironmentConstants$1;->val$resellerConfigCommand:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 68
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/debug/EnvironmentConstants$1;->val$resellerConfigCommand:Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;

    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetResellerConfiguration;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 72
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 70
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;->printStackTrace()V

    :goto_0
    return-void
.end method
