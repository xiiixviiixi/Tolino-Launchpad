.class Lde/telekom/epub/familysharing/FamilySharingActivity$4;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->showSharedDialog(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

.field final synthetic val$bookCover:Landroid/graphics/Bitmap;

.field final synthetic val$deliverableAuthor:Ljava/lang/String;

.field final synthetic val$deliverableTitle:Ljava/lang/String;

.field final synthetic val$familyMember:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$familyMember:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$deliverableTitle:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$deliverableAuthor:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$bookCover:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 145
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    const v2, 0x7f0f0113

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f0b0096

    .line 146
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 147
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    const v1, 0x7f0802b5

    .line 148
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/shamanland/fonticon/FontIconView;

    .line 149
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingActivity$4$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity$4$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity$4;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802ad

    .line 156
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 157
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity$4;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802b3

    .line 165
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 166
    new-instance v2, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity$4;Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0802b6

    .line 174
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 175
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$familyMember:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    const/4 v4, 0x1

    .line 176
    invoke-virtual {v1, v2, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 178
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v5, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$deliverableTitle:Ljava/lang/String;

    aput-object v5, v2, v3

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$deliverableAuthor:Ljava/lang/String;

    aput-object v3, v2, v4

    iget-object v3, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$familyMember:Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const v3, 0x7f0e0223

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0802b7

    .line 179
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 180
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0802b4

    .line 182
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 183
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->val$bookCover:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 185
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-virtual {v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 186
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
