.class Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$2;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "FamilyMembersDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lde/telekom/epub/business/models/familysharing/MemberData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$2;->this$0:Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 2

    .line 63
    iget-object v0, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 64
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 66
    :cond_0
    iget-object v0, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 68
    :goto_0
    iget-object v0, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 69
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 71
    :cond_1
    iget-object v0, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 73
    :goto_1
    iget-object v0, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    const/4 v1, 0x3

    if-nez v0, :cond_2

    .line 74
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 76
    :cond_2
    iget-object p2, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    invoke-interface {p1, v1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_2
    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 55
    check-cast p2, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$2;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "UPDATE OR ABORT `family_members` SET `id` = ?,`name` = ? WHERE `id` = ?"

    return-object v0
.end method
