.class public Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;
.super Landroid/widget/BaseAdapter;
.source "TimeZoneListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$TimeZoneComparator;
    }
.end annotation


# static fields
.field private static final HOURS_1:I = 0x36ee80

.field private static final KEY_DISPLAYNAME:Ljava/lang/String; = "name"

.field private static final KEY_GMT:Ljava/lang/String; = "gmt"

.field public static final KEY_ID:Ljava/lang/String; = "id"

.field private static final KEY_OFFSET:Ljava/lang/String; = "offset"

.field private static final XMLTAG_TIMEZONE:Ljava/lang/String; = "timezone"


# instance fields
.field private activity:Landroid/app/Activity;

.field private currentActive:I

.field private inflater:Landroid/view/LayoutInflater;

.field private mSelectedTimeZoneId:Ljava/lang/String;

.field private timeZoneList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/HashMap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 88
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->currentActive:I

    .line 89
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->activity:Landroid/app/Activity;

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getZones()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    const-string v0, "layout_inflater"

    .line 91
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private getBackgroundResource(III)I
    .locals 1

    mul-int v0, p2, p3

    .line 146
    rem-int/2addr p1, v0

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    mul-int p2, p2, p3

    if-lt p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const p1, 0x7f070077

    goto :goto_1

    :cond_1
    const p1, 0x7f070076

    :goto_1
    return p1
.end method

.method private getZones()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/HashMap;",
            ">;"
        }
    .end annotation

    const-string v0, "Timezone"

    .line 251
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 252
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    const/4 v10, 0x0

    .line 254
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f110001

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v11

    .line 255
    :goto_0
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    const/4 v12, 0x2

    if-eq v1, v12, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->next()I

    .line 258
    :goto_1
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v1

    const/4 v13, 0x3

    if-eq v1, v13, :cond_5

    .line 259
    :goto_2
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v1

    if-eq v1, v12, :cond_2

    .line 260
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 261
    new-instance v1, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$TimeZoneComparator;

    invoke-direct {v1, p0, v10}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$TimeZoneComparator;-><init>(Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$1;)V

    invoke-static {v7, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v7

    .line 264
    :cond_1
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->next()I

    goto :goto_2

    .line 266
    :cond_2
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "timezone"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    .line 267
    invoke-interface {v11, v1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 268
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->nextText()Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    move-object v2, v7

    move-wide v5, v8

    .line 269
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->addItem(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)V

    .line 271
    :cond_3
    :goto_3
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v1

    if-eq v1, v13, :cond_4

    .line 272
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->next()I

    goto :goto_3

    .line 274
    :cond_4
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->next()I

    goto :goto_1

    .line 276
    :cond_5
    invoke-interface {v11}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v1

    const-string v2, "Unable to read timezones.xml file"

    .line 280
    invoke-static {v0, v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :catch_1
    move-exception v1

    const-string v2, "Ill-formatted timezones.xml file"

    .line 278
    invoke-static {v0, v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 282
    :goto_4
    new-instance v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$TimeZoneComparator;

    invoke-direct {v0, p0, v10}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$TimeZoneComparator;-><init>(Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$1;)V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v7
.end method


# virtual methods
.method protected addItem(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/HashMap;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "id"

    .line 97
    invoke-virtual {v0, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "name"

    .line 98
    invoke-virtual {v0, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    invoke-static {p2}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p3

    .line 100
    invoke-virtual {p3, p4, p5}, Ljava/util/TimeZone;->getOffset(J)I

    move-result p3

    .line 101
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p4

    .line 102
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GMT"

    .line 103
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-gez p3, :cond_0

    const/16 v1, 0x2d

    .line 106
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/16 v1, 0x2b

    .line 108
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    const v1, 0x36ee80

    .line 111
    div-int v1, p4, v1

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    .line 112
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const v1, 0xea60

    .line 114
    div-int/2addr p4, v1

    .line 115
    rem-int/lit8 p4, p4, 0x3c

    const/16 v1, 0xa

    if-ge p4, v1, :cond_1

    const/16 v1, 0x30

    .line 118
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 120
    :cond_1
    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 122
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string p5, "gmt"

    invoke-virtual {v0, p5, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string p4, "offset"

    invoke-virtual {v0, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 126
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->currentActive:I

    .line 129
    :cond_2
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 137
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->activity:Landroid/app/Activity;

    .line 138
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    .line 139
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 171
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getSelectedTimeZoneElement()I
    .locals 5

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->mSelectedTimeZoneId:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 195
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 196
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->timeZoneList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashMap;

    .line 197
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->mSelectedTimeZoneId:Ljava/lang/String;

    const-string v4, "id"

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v1, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 214
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0b012b

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 216
    new-instance v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$1;)V

    const v1, 0x7f0805f2

    .line 218
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v1, 0x7f0805f3

    .line 220
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    const v1, 0x7f0805f1

    .line 222
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CompoundButton;

    iput-object v1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    .line 224
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 226
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;

    .line 229
    :goto_0
    check-cast p3, Lde/telekom/epub/ui/views/PagingView;

    .line 230
    invoke-virtual {p3}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v1

    .line 231
    invoke-virtual {p3}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result p3

    .line 229
    invoke-direct {p0, p1, v1, p3}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getBackgroundResource(III)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 233
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    const-string p3, "name"

    .line 234
    invoke-virtual {p1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const-string v1, "gmt"

    .line 235
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "id"

    .line 236
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 v2, 0x0

    .line 239
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->mSelectedTimeZoneId:Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 240
    iget-object v2, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->mSelectedTimeZoneId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 242
    :cond_1
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->checkbox:Landroid/widget/CompoundButton;

    invoke-virtual {p1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 243
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget-object p1, v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setSelectedTimeZoneByTimeZoneId(Ljava/lang/String;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->mSelectedTimeZoneId:Ljava/lang/String;

    .line 289
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->notifyDataSetChanged()V

    return-void
.end method
