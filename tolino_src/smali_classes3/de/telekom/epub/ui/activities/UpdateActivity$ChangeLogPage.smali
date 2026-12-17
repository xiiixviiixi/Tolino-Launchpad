.class Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;
.super Ljava/lang/Object;
.source "UpdateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UpdateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeLogPage"
.end annotation


# instance fields
.field private endAtLine:I

.field private endIndex:I

.field private startAtCharacterIndex:I

.field private final startAtLine:I

.field private final startIndex:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/UpdateActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;I)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;II)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/UpdateActivity;II)V
    .locals 0

    .line 73
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->this$0:Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput p2, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startIndex:I

    .line 75
    iput p3, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startAtLine:I

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;)I
    .locals 0

    .line 58
    iget p0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startAtLine:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;)I
    .locals 0

    .line 58
    iget p0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->endAtLine:I

    return p0
.end method


# virtual methods
.method public getEndIndex()I
    .locals 1

    .line 80
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->endIndex:I

    return v0
.end method

.method public getStartAtCharacterIndex()I
    .locals 1

    .line 85
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startAtCharacterIndex:I

    return v0
.end method

.method public getStartIndex()I
    .locals 1

    .line 90
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startIndex:I

    return v0
.end method

.method public setEndAtLine(I)V
    .locals 0

    .line 95
    iput p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->endAtLine:I

    return-void
.end method

.method public setEndIndex(I)V
    .locals 0

    .line 100
    iput p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->endIndex:I

    return-void
.end method

.method public setStartAtCharacterIndex(I)V
    .locals 0

    .line 105
    iput p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->startAtCharacterIndex:I

    return-void
.end method
