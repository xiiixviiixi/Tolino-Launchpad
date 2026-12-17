.class public Lde/telekom/epub/ui/activities/HomeHiddenHelper;
.super Ljava/lang/Object;
.source "HomeHiddenHelper.java"


# static fields
.field private static final KEY_AUTHORS:Ljava/lang/String; = "hidden_authors"

.field private static final KEY_BOOKS:Ljava/lang/String; = "hidden_books"

.field private static final KEY_COLLECTIONS:Ljava/lang/String; = "hidden_collections"

.field private static final PREFS:Ljava/lang/String; = "tolino_home_hidden"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getPrefs()Landroid/content/SharedPreferences;
    .locals 3

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const-string v1, "tolino_home_hidden"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;
    .locals 2

    if-nez p0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-nez v1, :cond_1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static saveSet(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static isAuthorHiddenInSet(Lde/telekom/epub/business/beans/BeanAuthor;Ljava/util/Set;)Z
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    goto :goto_0

    :cond_5
    :goto_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public static filterHomeDeliverables(Ljava/util/List;)Ljava/util/List;
    .locals 11

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_books"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    const-string v2, "hidden_authors"

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    const-string v3, "hidden_collections"

    invoke-static {v0, v3}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-object p0

    :cond_4
    :goto_0
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const/4 v8, 0x1

    sget-object v9, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    const/4 v10, -0x1

    invoke-static {v6, v7, v8, v9, v10}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForCollection(JZLde/telekom/epub/utils/OrderBy;I)Ljava/util/List;

    move-result-object v6

    if-nez v6, :cond_5

    goto :goto_1

    :cond_5
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v7, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    goto :goto_1

    :cond_8
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v7, :cond_9

    goto :goto_3

    :cond_9
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    goto :goto_3

    :cond_a
    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    goto :goto_3

    :cond_b
    invoke-virtual {v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthors()Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_c

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_c

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-static {v10, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isAuthorHiddenInSet(Lde/telekom/epub/business/beans/BeanAuthor;Ljava/util/Set;)Z

    move-result v10

    if-eqz v10, :cond_e

    goto :goto_3

    :cond_c
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_d
    return-object v5

    :cond_e
    goto :goto_4
.end method

.method public static getToggleLabel(Z)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_0

    const-string v0, "content_context_menu_show_on_home"

    goto :goto_0

    :cond_0
    const-string v0, "content_context_menu_hide_from_home"

    :goto_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "string"

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :goto_1
    if-eqz p0, :cond_3

    const-string v0, "Show on home"

    return-object v0

    :cond_3
    const-string v0, "Hide from home"

    return-object v0
.end method

.method public static getViewId(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static isAuthorHidden(Lde/telekom/epub/business/beans/BeanAuthor;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_authors"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isAuthorHiddenInSet(Lde/telekom/epub/business/beans/BeanAuthor;Ljava/util/Set;)Z

    move-result v0

    return v0
.end method

.method public static isBookHidden(J)Z
    .locals 2

    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_books"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isCollectionHidden(J)Z
    .locals 2

    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_collections"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static toggleAuthor(Lde/telekom/epub/business/beans/BeanAuthor;)Z
    .locals 7

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->isAuthorHidden(Lde/telekom/epub/business/beans/BeanAuthor;)Z

    move-result v0

    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "hidden_authors"

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    if-eqz v0, :cond_1

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    if-eqz v0, :cond_3

    invoke-interface {v3, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_2
    goto :goto_1

    :cond_6
    :goto_3
    invoke-static {v1, v2, v3}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->saveSet(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;)V

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    return v0

    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method public static toggleBook(J)Z
    .locals 5

    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_books"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    :goto_0
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->saveSet(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;)V

    return v4
.end method

.method public static toggleCollection(J)Z
    .locals 5

    invoke-static {}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hidden_collections"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->getSet(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    :goto_0
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/HomeHiddenHelper;->saveSet(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/Set;)V

    return v4
.end method
