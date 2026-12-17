.class Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;
.super Ljava/lang/Object;
.source "FontSettingsDialogNG.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setEllipsizedTextForCustomFonts(Lde/telekom/epub/ui/views/TelekomTextView;Ljava/lang/String;Landroid/graphics/Typeface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

.field final synthetic val$appliedTypeFace:Landroid/graphics/Typeface;

.field final synthetic val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic val$uncutText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;Lde/telekom/epub/ui/views/TelekomTextView;Landroid/graphics/Typeface;Ljava/lang/String;)V
    .locals 0

    .line 611
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p3, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$appliedTypeFace:Landroid/graphics/Typeface;

    iput-object p4, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$uncutText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 614
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 615
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    .line 616
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->this$0:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->access$3100(Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0602d9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 617
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$appliedTypeFace:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 618
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 619
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$uncutText:Ljava/lang/String;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v0, v1, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 620
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$uncutText:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 621
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$1;->val$textView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
