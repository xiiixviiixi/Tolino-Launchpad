.class public Lde/telekom/epub/ui/activities/menu/FeedbackActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "FeedbackActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;,
        Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;
    }
.end annotation


# static fields
.field public static final IN_BOOK_MENU_CURRENT_CHAPTER:Ljava/lang/String; = "inBookMenuCurrentChapter"

.field public static final IN_BOOK_MENU_FLAG:Ljava/lang/String; = "inBookMenu"

.field private static final inputDescriptionMAXLINES_DEFAULT:I = 0xa

.field private static final inputDescriptionMAXLINES_E2_V5:I = 0xf


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private currentChapter:Ljava/lang/String;

.field private dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

.field private feedbackEmail:Landroid/widget/EditText;

.field private feedbackText:Landroid/widget/EditText;

.field private isOpenByBookMenu:Z

.field private lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private progressDialog:Landroid/app/Dialog;

.field private screenshotPath:Ljava/lang/String;

.field private final screenshotPreviewClicked:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private sendButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->isOpenByBookMenu:Z

    const/4 v1, 0x0

    .line 54
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPath:Ljava/lang/String;

    .line 61
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPreviewClicked:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)Z
    .locals 0

    .line 43
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->verifyInput()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)Landroid/widget/Button;
    .locals 0

    .line 43
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->sendButton:Landroid/widget/Button;

    return-object p0
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 339
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 340
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 342
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private dismissFeedbackDialogInfo()V
    .locals 1

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    if-eqz v0, :cond_0

    .line 320
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private dismissWaitingDialog()V
    .locals 1

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 333
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 334
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->progressDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private generateFeedbackData()Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;
    .locals 4

    .line 246
    new-instance v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;)V

    .line 247
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const-string v2, "portrait"

    goto :goto_0

    :cond_0
    const-string v2, "landscape"

    .line 250
    :goto_0
    new-instance v3, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;

    invoke-direct {v3, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;)V

    .line 251
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;->family:Ljava/lang/String;

    .line 252
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;->style:Ljava/lang/String;

    .line 253
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPreferredFontSize()I

    move-result v1

    iput v1, v3, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;->size:I

    .line 254
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackEmail:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    if-eqz v1, :cond_1

    .line 255
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackEmail:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->email:Ljava/lang/String;

    .line 257
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->feedbackText:Ljava/lang/String;

    .line 258
    invoke-static {}, Lde/telekom/epub/application/Globals;->getHardwareType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->hardware:Ljava/lang/String;

    .line 259
    invoke-static {}, Lde/telekom/epub/application/Globals;->getOsVersion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->osVersion:Ljava/lang/String;

    .line 260
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->languageCode:Ljava/lang/String;

    .line 261
    iput-object v2, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->orientation:Ljava/lang/String;

    .line 262
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->platform:Ljava/lang/String;

    .line 263
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    iput v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->screenResolutionX:I

    .line 264
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    iput v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->screenResolutionY:I

    .line 265
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->softwareVersion:Ljava/lang/String;

    .line 266
    invoke-static {}, Lde/telekom/epub/application/Globals;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->renderingEngine:Ljava/lang/String;

    .line 267
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->recentlyOpenedBook:Ljava/lang/String;

    .line 268
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->format:Ljava/lang/String;

    .line 269
    iput-object v3, v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;->fontSettings:Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FontSettings;

    return-object v0
.end method

.method private getFeedbackData()Ljava/lang/String;
    .locals 5

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    const v2, 0x7f0e0277

    .line 185
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0274

    .line 186
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": Android "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getOsVersion()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e026f

    .line 187
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0273

    .line 188
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getOrientationName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0275

    .line 189
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0271

    .line 190
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0276

    .line 191
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0272

    .line 192
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v4, 0x7f0e0270

    .line 193
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getFeedbackScreenshotData()Ljava/lang/String;
    .locals 12

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0e028d

    .line 201
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e0284

    .line 202
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e028b

    .line 203
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e0285

    .line 204
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->currentChapter:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e028a

    .line 205
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v6

    int-to-double v6, v6

    iget-object v8, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v8}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v8

    int-to-double v8, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v6, v8

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double v6, v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-string v6, "%.2f"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "%)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e0286

    .line 206
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, 0x7f0e0296

    goto :goto_0

    :cond_0
    const v3, 0x7f0e0297

    :goto_0
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v3, 0x7f0e0288

    .line 207
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0x7f0e028c

    .line 210
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v10, 0x4130000000000000L    # 1048576.0

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v4, v7

    invoke-static {v3, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " MB\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const v2, 0x7f0e0287

    .line 212
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0e0289

    .line 213
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleSendingOfFeedback()V
    .locals 3

    .line 219
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->showWaitingDialog()V

    const/4 v0, 0x1

    .line 220
    invoke-static {p0, v0, v0, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionApi(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$JQ3-uwKt3Cz7UR1F7GJ5xv3KU28;->INSTANCE:Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$JQ3-uwKt3Cz7UR1F7GJ5xv3KU28;

    .line 221
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$AU3XmfbAMlRUXgdJxG1YNo4je1M;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$AU3XmfbAMlRUXgdJxG1YNo4je1M;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    .line 222
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 226
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 227
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$GEd3fpZq8gkz73HLVTPERaSGPvU;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$GEd3fpZq8gkz73HLVTPERaSGPvU;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    new-instance v2, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$g6fQB9YqtFz7isN4sO-kne5HsmQ;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$g6fQB9YqtFz7isN4sO-kne5HsmQ;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    .line 228
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 236
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private initButtons()V
    .locals 3

    const v0, 0x7f0800f1

    .line 138
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0800bc

    .line 139
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->sendButton:Landroid/widget/Button;

    const v2, 0x7f0e028f

    .line 140
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->sendButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 142
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->sendButton:Landroid/widget/Button;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$EKrtXrqcFAR50XUCiBw0Ol95_2Q;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$EKrtXrqcFAR50XUCiBw0Ol95_2Q;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->sendButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    const v0, 0x7f08006e

    .line 146
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$wzryppajFwa5bwPhHq3oMkCjGHs;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$wzryppajFwa5bwPhHq3oMkCjGHs;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->isOpenByBookMenu:Z

    if-eqz v0, :cond_0

    const v0, 0x7f08006f

    .line 153
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 154
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$n4TLjwdipofQrGMbTG5skyB1prE;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$n4TLjwdipofQrGMbTG5skyB1prE;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method private initEditTexts()V
    .locals 2

    const v0, 0x7f08006d

    .line 107
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    const v0, 0x7f08006c

    .line 108
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackEmail:Landroid/widget/EditText;

    .line 110
    new-instance v0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    .line 127
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 128
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackEmail:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 130
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x12

    if-eq v0, v1, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x13

    if-eq v0, v1, :cond_0

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxLines(I)V

    goto :goto_0

    .line 133
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxLines(I)V

    :goto_0
    return-void
.end method

.method private initTitle()V
    .locals 2

    .line 97
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->isOpenByBookMenu:Z

    const v1, 0x7f0800b9

    if-eqz v0, :cond_0

    .line 98
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0294

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0293

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const v0, 0x7f0800ba

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$9xi_p3lPJa7gZpoZYeJP5BgVhKw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$9xi_p3lPJa7gZpoZYeJP5BgVhKw;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 0

    .line 91
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->initTitle()V

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->initButtons()V

    .line 93
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->initEditTexts()V

    return-void
.end method

.method static synthetic lambda$handleSendingOfFeedback$8(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 221
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private previewScreenshot()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "feedback -> previewing feedback screenshot"

    .line 174
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/FeedbackShowPage;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 176
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPath:Ljava/lang/String;

    const-string v2, "imagePathPref"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 177
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private showFeedbackDialogInfo(I)V
    .locals 1

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    if-nez v0, :cond_0

    .line 312
    new-instance v0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    .line 314
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->setInfoType(I)V

    .line 315
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->show()V

    return-void
.end method

.method private showWaitingDialog()V
    .locals 1

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->progressDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 326
    invoke-static {p0, v0, v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->progressDialog:Landroid/app/Dialog;

    .line 328
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private verifyInput()Z
    .locals 4

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackEmail:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->validateEmail(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 242
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->feedbackText:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    if-lez v1, :cond_2

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    :cond_2
    return v2
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 346
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 347
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    .line 349
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissWaitingDialog()V

    .line 350
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissFeedbackDialogInfo()V

    const/4 v0, 0x0

    .line 351
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    return-void
.end method

.method public synthetic lambda$handleSendingOfFeedback$10$FeedbackActivity(Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 229
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissWaitingDialog()V

    const p1, 0x7f0e0295

    .line 230
    invoke-static {p0, p1}, Lde/telekom/epub/utils/Utils;->showToastOnTop(Landroid/content/Context;I)V

    .line 231
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$handleSendingOfFeedback$11$FeedbackActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 233
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissWaitingDialog()V

    .line 234
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$handleSendingOfFeedback$9$FeedbackActivity(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 223
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->generateFeedbackData()Lde/telekom/epub/ui/activities/menu/FeedbackActivity$FeedbackInfo;

    move-result-object p1

    .line 224
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPath:Ljava/lang/String;

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createFeedbackMultipartClient(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$initButtons$2$FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 143
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->handleSendingOfFeedback()V

    return-void
.end method

.method public synthetic lambda$initButtons$4$FeedbackActivity(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x1

    .line 147
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->showFeedbackDialogInfo(I)V

    .line 148
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getDeviceInfo()Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getFeedbackData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getCloseButton()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$VifGhqcWwy9JFLEf0-yuwoNDv5Y;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$VifGhqcWwy9JFLEf0-yuwoNDv5Y;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initButtons$7$FeedbackActivity(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x2

    .line 155
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->showFeedbackDialogInfo(I)V

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getDeviceInfo()Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getFeedbackScreenshotData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getCloseButton()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$0xH5pLBu54R1GKFG6K-eFAY3-eI;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$0xH5pLBu54R1GKFG6K-eFAY3-eI;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getScreenshotButton()Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    .line 161
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 162
    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$bAREwmUsblvRM8QfwhVuRZumcK8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$bAREwmUsblvRM8QfwhVuRZumcK8;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initTitle$1$FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$null$3$FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissFeedbackDialogInfo()V

    return-void
.end method

.method public synthetic lambda$null$5$FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 157
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissFeedbackDialogInfo()V

    return-void
.end method

.method public synthetic lambda$null$6$FeedbackActivity(Landroid/view/View;)V
    .locals 1

    .line 163
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->dismissFeedbackDialogInfo()V

    .line 164
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPreviewClicked:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPath:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 166
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->previewScreenshot()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$onCreate$0$FeedbackActivity(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 75
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPath:Ljava/lang/String;

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->screenshotPreviewClicked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 77
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->previewScreenshot()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 65
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    .line 66
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "inBookMenu"

    const/4 v1, 0x0

    .line 67
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->isOpenByBookMenu:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 70
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const-string v3, "inBookMenuCurrentChapter"

    .line 71
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->currentChapter:Ljava/lang/String;

    const/4 p1, 0x2

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    .line 72
    :cond_0
    invoke-static {v1}, Lde/telekom/epub/ui/utils/ScreenshotUtil;->handleFramebufferScreenshotGetPathObs(Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 73
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$OTJ9iyOQz_Bpthw7P4_a3VVPrxE;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$FeedbackActivity$OTJ9iyOQz_Bpthw7P4_a3VVPrxE;-><init>(Lde/telekom/epub/ui/activities/menu/FeedbackActivity;)V

    sget-object v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/ui/activities/menu/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 74
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 80
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_1
    const p1, 0x7f0b0021

    .line 83
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->setContentView(I)V

    .line 84
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p1

    .line 85
    invoke-virtual {p1, v2, v2}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 86
    invoke-virtual {p1}, Lde/telekom/epub/persistence/db/DbHelper;->close()V

    .line 87
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->initViews()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 306
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->disposeAll()V

    .line 307
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 298
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 300
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result v0

    .line 299
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;->setRequestedOrientation(I)V

    return-void
.end method
