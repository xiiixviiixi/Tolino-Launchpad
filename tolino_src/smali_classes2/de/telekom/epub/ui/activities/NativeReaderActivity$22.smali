.class Lde/telekom/epub/ui/activities/NativeReaderActivity$22;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectTypographyRows(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 2

    .line 1638
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1640
    nop

    .line 1641
    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_3
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6300()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_20

    .line 1642
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6300()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;
    invoke-static {v2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_21

    .line 1641
    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_20
    const/4 v0, 0x0

    .line 1644
    :goto_21
    add-int/lit8 v0, v0, 0x1

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6300()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    rem-int/2addr v0, v1

    .line 1645
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->HYPH_LANG_IDS:[Ljava/lang/String;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6300()[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v0

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6402(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1647
    :try_start_34
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v1, "native_reader_prefs"

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hyph_lang"

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    .line 1648
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->hyphLang:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6400(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_4f
    .catchall {:try_start_34 .. :try_end_4f} :catchall_50

    goto :goto_51

    .line 1649
    :catchall_50
    move-exception p1

    :goto_51
    nop

    .line 1650
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->syncTypographyUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1651
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$22;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1652
    return-void
.end method
