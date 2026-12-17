.class public Lde/telekom/epub/business/BusinessCall;
.super Ljava/lang/Object;
.source "BusinessCall.java"


# instance fields
.field private serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/commands/ServiceCommand;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lde/telekom/epub/business/BusinessCall;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    .line 27
    iput-object p1, p0, Lde/telekom/epub/business/BusinessCall;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    return-void
.end method


# virtual methods
.method getServiceCommand()Lde/telekom/epub/business/commands/ServiceCommand;
    .locals 1

    .line 36
    iget-object v0, p0, Lde/telekom/epub/business/BusinessCall;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    return-object v0
.end method
