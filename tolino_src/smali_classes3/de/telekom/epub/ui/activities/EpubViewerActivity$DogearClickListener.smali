.class Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DogearClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 181
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Ljava/lang/String;Z)V
    .locals 3

    .line 185
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz p1, :cond_2

    .line 186
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 188
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    .line 189
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p2}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$502(Lde/telekom/epub/ui/activities/EpubViewerActivity;J)J

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->getAllDogearsBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 199
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanDogear;

    .line 201
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->updateIsDeleted(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_0

    .line 205
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenText()Ljava/lang/String;

    move-result-object p2

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 209
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->invalidate()V

    :cond_2
    return-void
.end method
