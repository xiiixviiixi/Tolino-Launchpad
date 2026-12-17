.class public final synthetic Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$-rbnexYAzr518ZGqo33CZjbKnKQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$-rbnexYAzr518ZGqo33CZjbKnKQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/familysharing/-$$Lambda$FamilySharing$-rbnexYAzr518ZGqo33CZjbKnKQ;->f$0:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;

    check-cast p1, Ljava/lang/Boolean;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharing;->lambda$getResellerListBackend$0(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;Ljava/lang/Boolean;)V

    return-void
.end method
