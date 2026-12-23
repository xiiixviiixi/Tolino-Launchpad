.class Lde/telekom/epub/ui/activities/NativeReaderActivity$31;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->bindUserFontButton(Landroid/app/Dialog;Lde/telekom/epub/ui/views/TelekomRadioButton;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

.field final synthetic val$chosen:Lde/telekom/epub/ui/activities/UserFonts$Entry;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;Lde/telekom/epub/ui/activities/UserFonts$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->val$chosen:Lde/telekom/epub/ui/activities/UserFonts$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 2166
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->val$chosen:Lde/telekom/epub/ui/activities/UserFonts$Entry;

    if-nez p1, :cond_5

    return-void

    .line 2168
    :cond_5
    :try_start_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v0, "native_reader_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "user_font"

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->val$chosen:Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/UserFonts$Entry;->family:Ljava/lang/String;

    .line 2169
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "user_font_path"

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->val$chosen:Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/UserFonts$Entry;->path:Ljava/lang/String;

    .line 2170
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_2a

    goto :goto_2b

    .line 2171
    :catchall_2a
    move-exception p1

    :goto_2b
    nop

    .line 2172
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->findFontDialog()Landroid/app/Dialog;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/app/Dialog;

    move-result-object p1

    .line 2173
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyUserFontLabel(Landroid/app/Dialog;)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$5600(Lde/telekom/epub/ui/activities/NativeReaderActivity;Landroid/app/Dialog;)V

    .line 2174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$31;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 2175
    if-eqz p1, :cond_49

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 2176
    :try_start_44
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_49

    :catchall_48
    move-exception p1

    .line 2178
    :cond_49
    :goto_49
    return-void
.end method
