.class Lde/telekom/epub/ui/activities/NativeReaderActivity$24;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 1691
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 1693
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->typographyUpdating:Z
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6500(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 1694
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # setter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->embeddedStyleOn:Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6802(Lde/telekom/epub/ui/activities/NativeReaderActivity;Z)Z

    .line 1695
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    const-string v0, "embedded_style"

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->saveCustomizationBoolean(Ljava/lang/String;Z)V
    invoke-static {p1, v0, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6700(Lde/telekom/epub/ui/activities/NativeReaderActivity;Ljava/lang/String;Z)V

    .line 1696
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$24;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 1697
    return-void
.end method
