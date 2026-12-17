.class public Lde/telekom/epub/ui/utils/AppItemUtils$AppItemFactory;
.super Ljava/lang/Object;
.source "AppItemUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/utils/AppItemUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppItemFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createBrowserAppItem(ILjava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;
    .locals 2

    .line 174
    new-instance v0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;-><init>()V

    const-string v1, ""

    .line 175
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setName(Ljava/lang/String;)V

    .line 176
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setImageResourceId(I)V

    .line 177
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setTargetName(Ljava/lang/String;)V

    .line 178
    new-instance p0, Landroid/content/Intent;

    const-string p1, "android.intent.action.VIEW"

    invoke-direct {p0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 179
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 180
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setClickIntent(Landroid/content/Intent;)V

    return-object v0
.end method

.method public static createResolveInfoAppItem(Landroid/content/pm/ResolveInfo;Landroid/app/Activity;)Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;
    .locals 3

    .line 186
    new-instance v0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;-><init>()V

    .line 187
    iget-object v1, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setPackageName(Ljava/lang/String;)V

    .line 188
    iget-object v1, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setActivityName(Ljava/lang/String;)V

    .line 189
    invoke-static {}, Lde/telekom/epub/ui/utils/AppItemUtils;->access$000()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v2, ""

    .line 190
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 191
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 193
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setName(Ljava/lang/String;)V

    .line 195
    :goto_0
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, -0x1

    .line 198
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget p0, p1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 200
    invoke-static {}, Lde/telekom/epub/ui/utils/AppItemUtils;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NameNotFoundException"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    :goto_1
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setVersionCode(I)V

    .line 203
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0}, Landroid/content/Intent;-><init>()V

    .line 204
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->getActivityName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10200000

    .line 205
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 206
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setClickIntent(Landroid/content/Intent;)V

    return-object v0
.end method

.method public static createSystemAppItem(Landroid/app/Activity;)Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;
    .locals 3

    .line 212
    new-instance v0, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;-><init>()V

    const-string v1, "System"

    .line 213
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setName(Ljava/lang/String;)V

    const-string v1, "system"

    .line 214
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setPackageName(Ljava/lang/String;)V

    .line 215
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 218
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 220
    invoke-static {}, Lde/telekom/epub/ui/utils/AppItemUtils;->access$100()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NameNotFoundException"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, -0x1

    .line 222
    :goto_0
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setVersionCode(I)V

    .line 223
    new-instance p0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/utils/AppItemUtils$AppItem;->setClickIntent(Landroid/content/Intent;)V

    return-object v0
.end method
