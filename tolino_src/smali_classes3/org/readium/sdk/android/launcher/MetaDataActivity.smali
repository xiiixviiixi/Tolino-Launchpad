.class public Lorg/readium/sdk/android/launcher/MetaDataActivity;
.super Landroid/app/Activity;
.source "MetaDataActivity.java"


# instance fields
.field private back:Landroid/widget/Button;

.field private pckg:Lorg/readium/sdk/android/Package;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private initListener()V
    .locals 2

    .line 80
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->back:Landroid/widget/Button;

    new-instance v1, Lorg/readium/sdk/android/launcher/MetaDataActivity$1;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/MetaDataActivity$1;-><init>(Lorg/readium/sdk/android/launcher/MetaDataActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private varargs setStringOnTextView(II[Ljava/lang/Object;)V
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0, p2, p3}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 43
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 44
    sget p1, Lorg/readium/sdk/android/launcher/R$layout;->meta_data:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setContentView(I)V

    .line 46
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->backToBookView:I

    invoke-virtual {p0, p1}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->back:Landroid/widget/Button;

    .line 48
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 49
    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    const/high16 v1, 0x10000000

    if-ne v0, v1, :cond_0

    .line 50
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "bookname"

    .line 52
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->back:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-static {}, Lorg/readium/sdk/android/launcher/ContainerHolder;->getInstance()Lorg/readium/sdk/android/launcher/ContainerHolder;

    move-result-object v0

    const-string v1, "container_id"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/readium/sdk/android/launcher/ContainerHolder;->get(Ljava/lang/Object;)Lorg/readium/sdk/android/Container;

    move-result-object p1

    .line 55
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    .line 58
    :cond_0
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    if-eqz p1, :cond_1

    .line 59
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_title:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_title:I

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getTitle()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 60
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_subtitle:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_subtitle:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getSubtitle()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 61
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_full_title:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_full_title:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getFullTitle()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 62
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_package_id:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_package_id:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getPackageID()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 63
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_isbn:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_isbn:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getIsbn()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 64
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_language:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_language:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getLanguage()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 65
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_copyright_owner:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_copyright_owner:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getCopyrightOwner()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 66
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_source:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_source:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getSource()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 67
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_subjects:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_subjects:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getSubjects()Ljava/util/List;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 68
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_modification_date:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_modification_date:I

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v3}, Lorg/readium/sdk/android/Package;->getModificationDate()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-direct {p0, p1, v0, v2}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 69
    sget p1, Lorg/readium/sdk/android/launcher/R$id;->metadata_authors:I

    sget v0, Lorg/readium/sdk/android/launcher/R$string;->metadata_authors:I

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/MetaDataActivity;->pckg:Lorg/readium/sdk/android/Package;

    invoke-virtual {v2}, Lorg/readium/sdk/android/Package;->getAuthorList()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-direct {p0, p1, v0, v1}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->setStringOnTextView(II[Ljava/lang/Object;)V

    .line 72
    :cond_1
    invoke-direct {p0}, Lorg/readium/sdk/android/launcher/MetaDataActivity;->initListener()V

    return-void
.end method
