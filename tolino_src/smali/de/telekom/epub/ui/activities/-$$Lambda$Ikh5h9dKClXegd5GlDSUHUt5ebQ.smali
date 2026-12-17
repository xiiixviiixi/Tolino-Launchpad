.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;->f$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    return-void
.end method
