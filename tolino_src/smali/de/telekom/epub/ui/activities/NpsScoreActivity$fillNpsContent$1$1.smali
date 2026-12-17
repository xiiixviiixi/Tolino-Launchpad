.class public final Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;
.super Ljava/lang/Object;
.source "NpsScoreActivity.kt"

# interfaces
.implements Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NpsScoreActivity;->fillNpsContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "de/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1",
        "Lde/telekom/epub/ui/activities/menu/NpsBaseView$OnChoiceListener;",
        "onChoice",
        "",
        "hasChanged",
        "",
        "isValid",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NpsScoreActivity;)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;->this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChoice(ZZ)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 126
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;->this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$getNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$setNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;I)V

    :cond_0
    if-nez p2, :cond_1

    .line 129
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;->this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$getNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;)I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$setNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;I)V

    .line 131
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;->this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;

    sget p2, Lde/telekom/epub/R$id;->btnNpsSend:I

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomButton;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/NpsScoreActivity$fillNpsContent$1$1;->this$0:Lde/telekom/epub/ui/activities/NpsScoreActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->access$getNumAnswers$p(Lde/telekom/epub/ui/activities/NpsScoreActivity;)I

    move-result p2

    if-lez p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setActivated(Z)V

    return-void
.end method
