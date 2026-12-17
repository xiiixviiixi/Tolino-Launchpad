.class public interface abstract Lde/telekom/epub/familysharing/IFamilySharingActivity;
.super Ljava/lang/Object;
.source "IFamilySharingActivity.java"


# virtual methods
.method public abstract enableFamilyMembersListView()V
.end method

.method public abstract finish()V
.end method

.method public abstract initCommonViews()V
.end method

.method public abstract showContentSelectionGridView(Lde/telekom/epub/business/models/familysharing/MemberData;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
.end method

.method public abstract showErrorNotSharedDialog(Ljava/lang/Throwable;)V
.end method

.method public abstract showErrorNotUnSharedDialog(Ljava/lang/Throwable;)V
.end method

.method public abstract showMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;Z)V"
        }
    .end annotation
.end method

.method public abstract showNoContentAvailableDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end method

.method public abstract showSharedDialog(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract showUnSharedDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end method
