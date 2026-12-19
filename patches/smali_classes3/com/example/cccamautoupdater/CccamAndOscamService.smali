.class public final Lcom/example/cccamautoupdater/CccamAndOscamService;
.super Ljava/lang/Object;
.source "CccamAndOscamService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/cccamautoupdater/CccamAndOscamService$FetchTimeStore;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCccamAndOscamService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CccamAndOscamService.kt\ncom/example/cccamautoupdater/CccamAndOscamService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,1102:1\n1855#2,2:1103\n1855#2,2:1105\n1747#2,3:1108\n1603#2,9:1111\n1855#2:1120\n1856#2:1122\n1612#2:1123\n288#2,2:1124\n1747#2,3:1137\n288#2,2:1140\n288#2,2:1142\n1747#2,3:1144\n1747#2,3:1147\n288#2,2:1150\n288#2,2:1152\n1747#2,3:1154\n1#3:1107\n1#3:1121\n314#4,11:1126\n*S KotlinDebug\n*F\n+ 1 CccamAndOscamService.kt\ncom/example/cccamautoupdater/CccamAndOscamService\n*L\n118#1:1103,2\n150#1:1105,2\n239#1:1108,3\n243#1:1111,9\n243#1:1120\n243#1:1122\n243#1:1123\n461#1:1124,2\n917#1:1137,3\n930#1:1140,2\n950#1:1142,2\n968#1:1144,3\n980#1:1147,3\n1006#1:1150,2\n1068#1:1152,2\n842#1:1154,3\n243#1:1121\n657#1:1126,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000x\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\"\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\\B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J@\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010\u0017\u001a\u00020\u00162\u0006\u0010\u0018\u001a\u00020\u00162\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008\u001c\u0010\u001dJ\u000e\u0010\u001e\u001a\u00020\u00162\u0006\u0010\u001f\u001a\u00020\u0016J\u0006\u0010 \u001a\u00020\u0016J0\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008\"\u0010#J\u0010\u0010$\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u0016H\u0002J\u0010\u0010&\u001a\u00020\u00162\u0006\u0010\'\u001a\u00020\u0016H\u0002J\u0010\u0010(\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u0016H\u0002J*\u0010)\u001a\u00020*2\u0006\u0010\'\u001a\u00020\u00162\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0083@\u00a2\u0006\u0002\u0010+J6\u0010,\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020.0-0\u00152\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008/\u0010#J\u0012\u00100\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001601J\u0006\u00102\u001a\u00020\u0016J\u0010\u00103\u001a\u0004\u0018\u0001042\u0006\u00105\u001a\u00020\u0016J\u0008\u00106\u001a\u000207H\u0002J\u000c\u00108\u001a\u0008\u0012\u0004\u0012\u0002090-J\u0006\u0010:\u001a\u00020;J\u0010\u0010<\u001a\u00020;2\u0006\u00105\u001a\u00020\u0016H\u0002J\u0006\u0010=\u001a\u00020\u0016J\u0012\u0010>\u001a\u0004\u0018\u0001042\u0006\u0010?\u001a\u00020\u0016H\u0002J\u0010\u0010@\u001a\u0002072\u0006\u0010A\u001a\u000207H\u0002J@\u0010B\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001a2\u000e\u0008\u0002\u0010C\u001a\u0008\u0012\u0004\u0012\u00020\u00160-H\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008D\u0010EJ8\u0010F\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010G\u001a\u00020\u00162\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008H\u0010+J0\u0010I\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008J\u0010#J0\u0010K\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0082@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008M\u0010#J\u001a\u0010N\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u00162\u0008\u0010O\u001a\u0004\u0018\u00010\u0016H\u0002J\u0018\u0010P\u001a\u00020\u001b2\u0006\u00105\u001a\u00020\u00162\u0006\u0010Q\u001a\u000204H\u0002J\u0014\u0010R\u001a\u00020\u001b2\u000c\u0010S\u001a\u0008\u0012\u0004\u0012\u0002090-J8\u0010T\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010U\u001a\u00020;2\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008V\u0010WJ\u0018\u0010X\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u00162\u0006\u0010U\u001a\u00020;H\u0002J\u0018\u0010Y\u001a\u00020\u001b2\u0006\u0010%\u001a\u00020\u00162\u0006\u0010Q\u001a\u000204H\u0002J8\u0010Z\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u00152\u0006\u0010%\u001a\u00020\u00162\u0012\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u001b0\u001aH\u0086@\u00f8\u0001\u0000\u00f8\u0001\u0001\u00a2\u0006\u0004\u0008[\u0010+R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0007\u001a\u00020\u00088BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\r\u001a\n \u000f*\u0004\u0018\u00010\u000e0\u000e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0012\u0010\u000c\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0013\u001a\u00020\u0006X\u0082D\u00a2\u0006\u0002\n\u0000\u0082\u0002\u000b\n\u0002\u0008!\n\u0005\u0008\u00a1\u001e0\u0001\u00a8\u0006]"
    }
    d2 = {
        "Lcom/example/cccamautoupdater/CccamAndOscamService;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "cache24HoursMs",
        "",
        "client",
        "Lokhttp3/OkHttpClient;",
        "getClient",
        "()Lokhttp3/OkHttpClient;",
        "client$delegate",
        "Lkotlin/Lazy;",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "getPrefs",
        "()Landroid/content/SharedPreferences;",
        "prefs$delegate",
        "ttl13HoursMs",
        "addServerAndReader",
        "Lkotlin/Result;",
        "",
        "urlInput",
        "customLabelInput",
        "onLog",
        "Lkotlin/Function1;",
        "",
        "addServerAndReader-BWLJW6A",
        "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "appendTimedLog",
        "msg",
        "cachedSummary",
        "continueUpdate",
        "continueUpdate-gIAlu-s",
        "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "deleteOscamReader",
        "label",
        "deriveLabelFromUrl",
        "url",
        "ensureReaderExists",
        "fetchFromSite",
        "Lcom/example/cccamautoupdater/ScrapeOutcome;",
        "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchReadersStatusList",
        "",
        "Lcom/example/cccamautoupdater/ReaderStatusItem;",
        "fetchReadersStatusList-gIAlu-s",
        "getAllKnownUsers",
        "",
        "getCachedLogs24h",
        "getScrapedData",
        "Lcom/example/cccamautoupdater/OscamLineData;",
        "serverId",
        "getScrapedMap",
        "Lorg/json/JSONObject;",
        "getServers",
        "Lcom/example/cccamautoupdater/ServerSource;",
        "hasPendingOrCached",
        "",
        "isFreshUnder0h",
        "nowTimeStr",
        "parseOscamData",
        "text",
        "pruneExpiredCache24h",
        "map",
        "pushCachedToOscam",
        "partialFailures",
        "pushCachedToOscam-0E7RQCE",
        "(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "removeServerAndReader",
        "queryInput",
        "removeServerAndReader-0E7RQCE",
        "runFullUpdate",
        "runFullUpdate-gIAlu-s",
        "runScrapeOnly",
        "logTimed",
        "runScrapeOnly-gIAlu-s",
        "saveLastUser",
        "user",
        "saveScrapedData",
        "data",
        "saveServers",
        "servers",
        "setReadersPower",
        "enable",
        "setReadersPower-0E7RQCE",
        "(ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "setSingleReaderEnabled",
        "updateOscamReaderFields",
        "updateSingleReader",
        "updateSingleReader-0E7RQCE",
        "FetchTimeStore",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final cache24HoursMs:J

.field private final client$delegate:Lkotlin/Lazy;

.field private final context:Landroid/content/Context;

.field private final prefs$delegate:Lkotlin/Lazy;

.field private final ttl13HoursMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/example/cccamautoupdater/CccamAndOscamService;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->context:Landroid/content/Context;

    .line 79
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$prefs$2;

    invoke-direct {v0, p0}, Lcom/example/cccamautoupdater/CccamAndOscamService$prefs$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->prefs$delegate:Lkotlin/Lazy;

    .line 80
    sget-object v0, Lcom/example/cccamautoupdater/CccamAndOscamService$client$2;->INSTANCE:Lcom/example/cccamautoupdater/CccamAndOscamService$client$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->client$delegate:Lkotlin/Lazy;

    .line 124
    const-wide/32 v0, 0x2ca1c80

    iput-wide v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->ttl13HoursMs:J

    .line 125
    const-wide/32 v0, 0x5265c00

    iput-wide v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->cache24HoursMs:J

    .line 78
    return-void
.end method

.method public static final synthetic access$deleteOscamReader(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;

    .line 78
    invoke-direct {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->deleteOscamReader(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$deriveLabelFromUrl(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "url"    # Ljava/lang/String;

    .line 78
    invoke-direct {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->deriveLabelFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$ensureReaderExists(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;

    .line 78
    invoke-direct {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->ensureReaderExists(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$fetchFromSite(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "onLog"    # Lkotlin/jvm/functions/Function1;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 78
    invoke-direct {p0, p1, p2, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService;->fetchFromSite(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getClient(Lcom/example/cccamautoupdater/CccamAndOscamService;)Lokhttp3/OkHttpClient;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 78
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getContext$p(Lcom/example/cccamautoupdater/CccamAndOscamService;)Landroid/content/Context;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 78
    iget-object v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static final synthetic access$getPrefs(Lcom/example/cccamautoupdater/CccamAndOscamService;)Landroid/content/SharedPreferences;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 78
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getScrapedMap(Lcom/example/cccamautoupdater/CccamAndOscamService;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 78
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$parseOscamData(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "text"    # Ljava/lang/String;

    .line 78
    invoke-direct {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$runScrapeOnly-gIAlu-s(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "logTimed"    # Lkotlin/jvm/functions/Function1;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->runScrapeOnly-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$saveLastUser(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "user"    # Ljava/lang/String;

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->saveLastUser(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$saveScrapedData(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "serverId"    # Ljava/lang/String;
    .param p2, "data"    # Lcom/example/cccamautoupdater/OscamLineData;

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->saveScrapedData(Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V

    return-void
.end method

.method public static final synthetic access$setSingleReaderEnabled(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Z)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->setSingleReaderEnabled(Ljava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$updateOscamReaderFields(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "data"    # Lcom/example/cccamautoupdater/OscamLineData;

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->updateOscamReaderFields(Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V

    return-void
.end method

.method private final deleteOscamReader(Ljava/lang/String;)V
    .locals 8
    .param p1, "label"    # Ljava/lang/String;

    .line 989
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://192.168.137.4:8888/readers.html?label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&action=Delete"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 990
    .local v0, "delUrl":Ljava/lang/String;
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v2, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object v2, v1

    check-cast v2, Lokhttp3/Response;

    .local v2, "resp":Lokhttp3/Response;
    const/4 v3, 0x0

    .line 991
    .local v3, "$i$a$-use-CccamAndOscamService$deleteOscamReader$1":I
    invoke-virtual {v2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v4

    const/16 v5, 0x194

    if-ne v4, v5, :cond_0

    goto :goto_0

    .line 992
    :cond_0
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062e\u0637\u0627 \u062f\u0631 \u062d\u0630\u0641 \u0631\u06cc\u062f\u0631 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "delUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    throw v4

    .line 994
    .restart local v0    # "delUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    :cond_1
    :goto_0
    nop

    .end local v2    # "resp":Lokhttp3/Response;
    .end local v3    # "$i$a$-use-CccamAndOscamService$deleteOscamReader$1":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 990
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 995
    return-void

    .line 990
    :catchall_0
    move-exception v2

    .end local v0    # "delUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v0    # "delUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private final deriveLabelFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "url"    # Ljava/lang/String;

    .line 649
    const-string v0, ""

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 1107
    .local v1, "$this$deriveLabelFromUrl_u24lambda_u2432":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v2, 0x0

    .line 649
    .local v2, "$i$a$-runCatching-CccamAndOscamService$deriveLabelFromUrl$host$1":I
    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    move-object v3, v0

    .end local v1    # "$this$deriveLabelFromUrl_u24lambda_u2432":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v2    # "$i$a$-runCatching-CccamAndOscamService$deriveLabelFromUrl$host$1":I
    :cond_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    check-cast v0, Ljava/lang/String;

    .line 650
    .local v0, "host":Ljava/lang/String;
    const-string v1, "www."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 651
    const-string v2, "."

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v1, v2, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 652
    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1107
    const/4 v1, 0x0

    .line 652
    .local v1, "$i$a$-ifBlank-CccamAndOscamService$deriveLabelFromUrl$1":I
    nop

    .end local v1    # "$i$a$-ifBlank-CccamAndOscamService$deriveLabelFromUrl$1":I
    const-string v1, "reader"

    :cond_2
    check-cast v1, Ljava/lang/String;

    .line 650
    return-object v1
.end method

.method private final ensureReaderExists(Ljava/lang/String;)V
    .locals 33
    .param p1, "label"    # Ljava/lang/String;

    .line 912
    move-object/from16 v1, p1

    const-string v2, "input[name=user]"

    const-string v3, ""

    const-string v4, "form"

    const-string v5, "select(...)"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://192.168.137.4:8888/readerconfig.html?label="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 913
    .local v7, "checkUrl":Ljava/lang/String;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    move-object v11, v0

    .local v11, "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v12, 0x0

    .line 914
    .local v12, "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    invoke-direct {v11}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v13, Lokhttp3/Request$Builder;

    invoke-direct {v13}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v13, v7}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v13

    invoke-virtual {v0, v13}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v13

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v14, 0x0

    .line 915
    .local v14, "$i$a$-use-CccamAndOscamService$ensureReaderExists$exists$1$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v15

    if-nez v15, :cond_0

    const/4 v0, 0x0

    goto :goto_3

    .line 916
    :cond_0
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v15

    if-eqz v15, :cond_1

    invoke-virtual {v15}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v15

    goto :goto_0

    :cond_1
    const/4 v15, 0x0

    :goto_0
    if-nez v15, :cond_2

    move-object v15, v3

    .line 917
    .local v15, "html":Ljava/lang/String;
    :cond_2
    invoke-static {v15}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v8

    invoke-virtual {v8, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 1137
    .local v17, "$i$f$any":I
    instance-of v10, v8, Ljava/util/Collection;

    if-eqz v10, :cond_3

    move-object v10, v8

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3

    move-object/from16 v20, v0

    const/4 v0, 0x0

    goto :goto_2

    .line 1138
    :cond_3
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lorg/jsoup/nodes/Element;

    move-object/from16 v20, v19

    .local v20, "it":Lorg/jsoup/nodes/Element;
    const/16 v19, 0x0

    .line 917
    .local v19, "$i$a$-any-CccamAndOscamService$ensureReaderExists$exists$1$1$1":I
    move-object/from16 v9, v20

    move-object/from16 v20, v0

    .end local v0    # "resp":Lokhttp3/Response;
    .local v9, "it":Lorg/jsoup/nodes/Element;
    .local v20, "resp":Lokhttp3/Response;
    invoke-virtual {v9, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1138
    .end local v9    # "it":Lorg/jsoup/nodes/Element;
    .end local v19    # "$i$a$-any-CccamAndOscamService$ensureReaderExists$exists$1$1$1":I
    if-nez v0, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v0, v20

    goto :goto_1

    .line 1139
    .end local v18    # "element$iv":Ljava/lang/Object;
    .end local v20    # "resp":Lokhttp3/Response;
    .restart local v0    # "resp":Lokhttp3/Response;
    :cond_5
    move-object/from16 v20, v0

    .end local v0    # "resp":Lokhttp3/Response;
    .restart local v20    # "resp":Lokhttp3/Response;
    const/4 v0, 0x0

    .line 917
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$any":I
    :goto_2
    nop

    .line 914
    .end local v14    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$exists$1$1":I
    .end local v15    # "html":Ljava/lang/String;
    .end local v20    # "resp":Lokhttp3/Response;
    :goto_3
    const/4 v8, 0x0

    :try_start_2
    invoke-static {v13, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v11    # "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 913
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 914
    .restart local v11    # "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    :catchall_0
    move-exception v0

    move-object v8, v0

    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v11    # "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    .end local p1    # "label":Ljava/lang/String;
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v11    # "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_4
    invoke-static {v13, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    throw v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 913
    .end local v11    # "$this$ensureReaderExists_u24lambda_u2440":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$exists$1":I
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_2
    move-exception v0

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 919
    :goto_4
    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    move-object v0, v9

    :cond_6
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 913
    move v8, v0

    .line 921
    .local v8, "exists":Z
    if-eqz v8, :cond_7

    return-void

    .line 923
    :cond_7
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 924
    new-instance v9, Lokhttp3/Request$Builder;

    invoke-direct {v9}, Lokhttp3/Request$Builder;-><init>()V

    const-string v10, "http://192.168.137.4:8888/readers.html"

    invoke-virtual {v9, v10}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v9

    invoke-virtual {v9}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v9

    .line 923
    invoke-virtual {v0, v9}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    .line 925
    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;

    :try_start_5
    move-object v0, v9

    check-cast v0, Lokhttp3/Response;

    .restart local v0    # "resp":Lokhttp3/Response;
    const/4 v10, 0x0

    .line 926
    .local v10, "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v11

    if-eqz v11, :cond_32

    .line 927
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_13

    if-eqz v11, :cond_8

    :try_start_6
    invoke-virtual {v11}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    .line 925
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v10    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    :catchall_3
    move-exception v0

    move-object v1, v0

    move/from16 v19, v8

    goto/16 :goto_24

    .line 927
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v10    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    :cond_8
    const/4 v11, 0x0

    :goto_5
    if-nez v11, :cond_9

    move-object v11, v3

    .line 925
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v10    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    :cond_9
    const/4 v10, 0x0

    invoke-static {v9, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 923
    move-object v9, v11

    .line 929
    .local v9, "readersHtml":Ljava/lang/String;
    invoke-static {v9}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v10

    .line 930
    .local v10, "doc":Lorg/jsoup/nodes/Document;
    invoke-virtual {v10, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1140
    .local v11, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lorg/jsoup/nodes/Element;

    .local v14, "form":Lorg/jsoup/nodes/Element;
    const/4 v15, 0x0

    .line 931
    .local v15, "$i$a$-firstOrNull-CccamAndOscamService$ensureReaderExists$addForm$1":I
    move-object/from16 v17, v0

    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v17, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const-string v0, "input[name=label], input[name*=label], select[name*=protocol], select[name=protocol]"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    .line 1140
    .end local v14    # "form":Lorg/jsoup/nodes/Element;
    .end local v15    # "$i$a$-firstOrNull-CccamAndOscamService$ensureReaderExists$addForm$1":I
    if-nez v0, :cond_a

    goto :goto_7

    :cond_a
    move-object/from16 v0, v17

    goto :goto_6

    .line 1141
    .end local v13    # "element$iv":Ljava/lang/Object;
    .end local v17    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_b
    move-object/from16 v17, v0

    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 930
    .end local v11    # "$i$f$firstOrNull":I
    .end local v17    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_7
    check-cast v13, Lorg/jsoup/nodes/Element;

    if-nez v13, :cond_c

    .line 932
    invoke-virtual {v10, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lorg/jsoup/nodes/Element;

    .line 930
    :cond_c
    move-object v11, v13

    .line 934
    .local v11, "addForm":Lorg/jsoup/nodes/Element;
    if-eqz v11, :cond_1f

    .line 935
    new-instance v0, Lokhttp3/FormBody$Builder;

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-direct {v0, v14, v13, v14}, Lokhttp3/FormBody$Builder;-><init>(Ljava/nio/charset/Charset;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 936
    .local v0, "builder":Lokhttp3/FormBody$Builder;
    const/4 v13, 0x0

    .line 937
    .local v13, "addedLabel":Z
    const-string v14, "input[name]"

    invoke-virtual {v11, v14}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v14

    invoke-virtual {v14}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_8
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const-string v12, "attr(...)"

    move-object/from16 v18, v3

    const-string v3, "name"

    move/from16 v19, v8

    .end local v8    # "exists":Z
    .local v19, "exists":Z
    const-string v8, "value"

    move-object/from16 v20, v9

    .end local v9    # "readersHtml":Ljava/lang/String;
    .local v20, "readersHtml":Ljava/lang/String;
    const-string v9, "label"

    if-eqz v15, :cond_12

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/jsoup/nodes/Element;

    .line 938
    .local v15, "input":Lorg/jsoup/nodes/Element;
    invoke-virtual {v15, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 939
    .local v3, "n":Ljava/lang/String;
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v21, v3

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v21

    if-nez v21, :cond_10

    .line 940
    move-object/from16 v21, v10

    const/4 v10, 0x1

    .end local v10    # "doc":Lorg/jsoup/nodes/Document;
    .local v21, "doc":Lorg/jsoup/nodes/Document;
    invoke-static {v3, v9, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    if-nez v16, :cond_f

    move-object/from16 v22, v14

    move-object v14, v3

    check-cast v14, Ljava/lang/CharSequence;

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v14, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_d

    goto :goto_9

    .line 943
    :cond_d
    const-string v9, "type"

    invoke-virtual {v15, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "hidden"

    invoke-static {v9, v14, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_e

    const-string v9, "checked"

    invoke-virtual {v15, v9}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 944
    :cond_e
    invoke-virtual {v15, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3, v8}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    goto :goto_a

    .line 940
    :cond_f
    move-object/from16 v22, v14

    .line 941
    :goto_9
    invoke-virtual {v0, v3, v1}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 942
    const/4 v13, 0x1

    move-object/from16 v3, v18

    move/from16 v8, v19

    move-object/from16 v9, v20

    move-object/from16 v10, v21

    move-object/from16 v14, v22

    goto :goto_8

    .line 939
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v10    # "doc":Lorg/jsoup/nodes/Document;
    :cond_10
    move-object/from16 v21, v10

    move-object/from16 v22, v14

    .line 937
    .end local v3    # "n":Ljava/lang/String;
    .end local v10    # "doc":Lorg/jsoup/nodes/Document;
    .end local v15    # "input":Lorg/jsoup/nodes/Element;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    :cond_11
    :goto_a
    move-object/from16 v3, v18

    move/from16 v8, v19

    move-object/from16 v9, v20

    move-object/from16 v10, v21

    move-object/from16 v14, v22

    goto/16 :goto_8

    .line 947
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v10    # "doc":Lorg/jsoup/nodes/Document;
    :cond_12
    move-object/from16 v21, v10

    .end local v10    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    const-string v10, "select[name]"

    invoke-virtual {v11, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const-string v15, "cccam"

    if-eqz v14, :cond_1a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 948
    .local v14, "sel":Lorg/jsoup/nodes/Element;
    move-object/from16 v22, v10

    invoke-virtual {v14, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 949
    .local v10, "n":Ljava/lang/String;
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v23, v10

    check-cast v23, Ljava/lang/CharSequence;

    invoke-static/range {v23 .. v23}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v23

    if-nez v23, :cond_19

    .line 950
    move-object/from16 v23, v3

    const-string v3, "option"

    move-object/from16 v24, v6

    invoke-virtual {v14, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v25, 0x0

    .line 1142
    .local v25, "$i$f$firstOrNull":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_c
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_16

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v28, v6

    .end local v6    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v27, "element$iv":Ljava/lang/Object;
    .local v28, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    move-object/from16 v6, v27

    check-cast v6, Lorg/jsoup/nodes/Element;

    .local v6, "it":Lorg/jsoup/nodes/Element;
    const/16 v29, 0x0

    .line 951
    .local v29, "$i$a$-firstOrNull-CccamAndOscamService$ensureReaderExists$ccOpt$1":I
    move-object/from16 v30, v2

    invoke-virtual {v6, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v31, v4

    const/4 v4, 0x1

    invoke-static {v2, v15, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    const-string v4, "text(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    move-object v4, v15

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v32, v6

    const/4 v6, 0x1

    .end local v6    # "it":Lorg/jsoup/nodes/Element;
    .local v32, "it":Lorg/jsoup/nodes/Element;
    invoke-static {v2, v4, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_d

    :cond_13
    const/4 v2, 0x0

    goto :goto_e

    .end local v32    # "it":Lorg/jsoup/nodes/Element;
    .restart local v6    # "it":Lorg/jsoup/nodes/Element;
    :cond_14
    move-object/from16 v32, v6

    .end local v6    # "it":Lorg/jsoup/nodes/Element;
    .restart local v32    # "it":Lorg/jsoup/nodes/Element;
    :goto_d
    const/4 v2, 0x1

    .line 1142
    .end local v29    # "$i$a$-firstOrNull-CccamAndOscamService$ensureReaderExists$ccOpt$1":I
    .end local v32    # "it":Lorg/jsoup/nodes/Element;
    :goto_e
    if-eqz v2, :cond_15

    goto :goto_f

    :cond_15
    move-object/from16 v6, v28

    move-object/from16 v2, v30

    move-object/from16 v4, v31

    goto :goto_c

    .line 1143
    .end local v27    # "element$iv":Ljava/lang/Object;
    .end local v28    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v6, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_16
    move-object/from16 v30, v2

    move-object/from16 v31, v4

    move-object/from16 v28, v6

    .end local v6    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v28    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v27, 0x0

    .line 950
    .end local v25    # "$i$f$firstOrNull":I
    .end local v28    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_f
    check-cast v27, Lorg/jsoup/nodes/Element;

    if-nez v27, :cond_17

    .line 952
    const-string v2, "option[selected]"

    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Lorg/jsoup/nodes/Element;

    .line 950
    if-nez v27, :cond_17

    .line 952
    invoke-virtual {v14, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Lorg/jsoup/nodes/Element;

    .line 950
    :cond_17
    move-object/from16 v2, v27

    .line 953
    .local v2, "ccOpt":Lorg/jsoup/nodes/Element;
    if-eqz v2, :cond_18

    invoke-virtual {v2, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    :cond_18
    move-object/from16 v10, v22

    move-object/from16 v3, v23

    move-object/from16 v6, v24

    move-object/from16 v2, v30

    move-object/from16 v4, v31

    goto/16 :goto_b

    .line 949
    .end local v2    # "ccOpt":Lorg/jsoup/nodes/Element;
    :cond_19
    move-object/from16 v30, v2

    move-object/from16 v23, v3

    move-object/from16 v31, v4

    move-object/from16 v24, v6

    move-object/from16 v10, v22

    goto/16 :goto_b

    .line 955
    .end local v10    # "n":Ljava/lang/String;
    .end local v14    # "sel":Lorg/jsoup/nodes/Element;
    :cond_1a
    move-object/from16 v30, v2

    move-object/from16 v31, v4

    move-object/from16 v24, v6

    if-nez v13, :cond_1b

    invoke-virtual {v0, v9, v1}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 956
    :cond_1b
    const-string v2, "select[name=protocol], input[name=protocol]"

    invoke-virtual {v11, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 957
    const-string v2, "protocol"

    invoke-virtual {v0, v2, v15}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 959
    :cond_1c
    const-string v2, "Add"

    const-string v3, "action"

    invoke-virtual {v0, v3, v2}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 961
    invoke-virtual {v11, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 1107
    const/4 v2, 0x0

    .line 961
    .local v2, "$i$a$-ifBlank-CccamAndOscamService$ensureReaderExists$actionAttr$1":I
    nop

    .end local v2    # "$i$a$-ifBlank-CccamAndOscamService$ensureReaderExists$actionAttr$1":I
    const-string v2, "readers.html"

    :cond_1d
    check-cast v2, Ljava/lang/String;

    .line 962
    .local v2, "actionAttr":Ljava/lang/String;
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "http"

    const/4 v4, 0x2

    const/4 v6, 0x0

    const/4 v8, 0x0

    invoke-static {v2, v3, v8, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    move-object v3, v2

    goto :goto_10

    :cond_1e
    const-string v3, "/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://192.168.137.4:8888/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 963
    .local v3, "postUrl":Ljava/lang/String;
    :goto_10
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v4

    new-instance v6, Lokhttp3/Request$Builder;

    invoke-direct {v6}, Lokhttp3/Request$Builder;-><init>()V

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    invoke-virtual {v0}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v8

    check-cast v8, Lokhttp3/RequestBody;

    invoke-virtual {v6, v8}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v6

    invoke-virtual {v6}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v6

    invoke-virtual {v4, v6}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v4

    invoke-interface {v4}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Response;->close()V

    goto :goto_11

    .line 934
    .end local v0    # "builder":Lokhttp3/FormBody$Builder;
    .end local v2    # "actionAttr":Ljava/lang/String;
    .end local v3    # "postUrl":Ljava/lang/String;
    .end local v13    # "addedLabel":Z
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v8    # "exists":Z
    .restart local v9    # "readersHtml":Ljava/lang/String;
    .local v10, "doc":Lorg/jsoup/nodes/Document;
    :cond_1f
    move-object/from16 v30, v2

    move-object/from16 v18, v3

    move-object/from16 v31, v4

    move-object/from16 v24, v6

    move/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    .line 966
    .end local v8    # "exists":Z
    .end local v9    # "readersHtml":Ljava/lang/String;
    .end local v10    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v19    # "exists":Z
    .restart local v20    # "readersHtml":Ljava/lang/String;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    :goto_11
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    move-object v2, v0

    .local v2, "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v3, 0x0

    .line 967
    .local v3, "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    invoke-direct {v2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, v7}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    invoke-virtual {v0, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_b

    :try_start_8
    move-object v0, v4

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v6, 0x0

    .line 968
    .local v6, "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v8

    if-eqz v8, :cond_25

    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    if-eqz v8, :cond_20

    :try_start_9
    invoke-virtual {v8}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_12

    .line 967
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    :catchall_4
    move-exception v0

    move-object v6, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    move-object/from16 v9, v31

    goto/16 :goto_17

    .line 968
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    :cond_20
    const/4 v8, 0x0

    :goto_12
    if-nez v8, :cond_21

    move-object/from16 v8, v18

    :cond_21
    :try_start_a
    invoke-static {v8}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    move-object/from16 v9, v31

    :try_start_b
    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1144
    .local v10, "$i$f$any":I
    instance-of v12, v8, Ljava/util/Collection;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    if-eqz v12, :cond_22

    :try_start_c
    move-object v12, v8

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    if-eqz v12, :cond_22

    move-object/from16 v23, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    const/4 v0, 0x0

    goto :goto_14

    .line 967
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$any":I
    :catchall_5
    move-exception v0

    move-object v6, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    goto/16 :goto_17

    .line 1145
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .restart local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$any":I
    :cond_22
    :try_start_d
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_13
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_24

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lorg/jsoup/nodes/Element;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .local v14, "it":Lorg/jsoup/nodes/Element;
    const/4 v15, 0x0

    .line 968
    .local v15, "$i$a$-any-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1$1":I
    move-object/from16 v23, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    .end local v0    # "resp":Lokhttp3/Response;
    .end local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local v22, "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local v23, "resp":Lokhttp3/Response;
    :try_start_e
    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 1145
    .end local v14    # "it":Lorg/jsoup/nodes/Element;
    .end local v15    # "$i$a$-any-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1$1":I
    if-nez v0, :cond_23

    const/4 v0, 0x1

    goto :goto_14

    :cond_23
    move-object/from16 v30, v2

    move-object/from16 v2, v22

    move-object/from16 v0, v23

    goto :goto_13

    .line 967
    .end local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$any":I
    .end local v13    # "element$iv":Ljava/lang/Object;
    .end local v23    # "resp":Lokhttp3/Response;
    :catchall_6
    move-exception v0

    move-object v6, v0

    goto :goto_17

    .line 1146
    .end local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .restart local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$any":I
    :cond_24
    move-object/from16 v23, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    .end local v0    # "resp":Lokhttp3/Response;
    .end local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v23    # "resp":Lokhttp3/Response;
    const/4 v0, 0x0

    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$any":I
    :goto_14
    if-eqz v0, :cond_26

    const/4 v0, 0x1

    goto :goto_15

    .line 967
    .end local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .end local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v23    # "resp":Lokhttp3/Response;
    .restart local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :catchall_7
    move-exception v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    goto :goto_16

    .line 968
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    :cond_25
    move-object/from16 v23, v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    move-object/from16 v9, v31

    .line 1146
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v23    # "resp":Lokhttp3/Response;
    :cond_26
    const/4 v0, 0x0

    .line 968
    :goto_15
    nop

    .line 967
    .end local v6    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$createdAfterPost$1$1":I
    .end local v23    # "resp":Lokhttp3/Response;
    const/4 v6, 0x0

    :try_start_f
    invoke-static {v4, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    .end local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 966
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    goto :goto_19

    .line 967
    .restart local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v3    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    :catchall_8
    move-exception v0

    move-object/from16 v22, v2

    move-object/from16 v2, v30

    move-object/from16 v9, v31

    :goto_16
    move-object v6, v0

    .end local v2    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v3    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    :goto_17
    :try_start_10
    throw v6
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .restart local v3    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .restart local v19    # "exists":Z
    .restart local v20    # "readersHtml":Ljava/lang/String;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v8, v0

    :try_start_11
    invoke-static {v4, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    throw v8
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_a

    .line 966
    .end local v3    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$createdAfterPost$1":I
    .end local v22    # "$this$ensureReaderExists_u24lambda_u2447":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .restart local v19    # "exists":Z
    .restart local v20    # "readersHtml":Ljava/lang/String;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_a
    move-exception v0

    goto :goto_18

    :catchall_b
    move-exception v0

    move-object/from16 v2, v30

    move-object/from16 v9, v31

    :goto_18
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 970
    :goto_19
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    move-object v0, v4

    :cond_27
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 966
    move v3, v0

    .line 972
    .local v3, "createdAfterPost":Z
    if-nez v3, :cond_31

    .line 974
    const/4 v4, 0x2

    new-array v0, v4, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://192.168.137.4:8888/readers.html?label="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "&protocol=cccam&action=Add"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x0

    aput-object v4, v0, v8

    .line 975
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v8, v24

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x1

    aput-object v4, v0, v8

    .line 974
    nop

    .line 973
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    .line 977
    .local v6, "getUrl":Ljava/lang/String;
    :try_start_12
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 1107
    .local v0, "$this$ensureReaderExists_u24lambda_u2448":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v10, 0x0

    .line 977
    .local v10, "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$1":I
    invoke-direct {v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v12

    new-instance v13, Lokhttp3/Request$Builder;

    invoke-direct {v13}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v13, v6}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v13

    invoke-virtual {v12, v13}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v12

    invoke-interface {v12}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v12

    invoke-virtual {v12}, Lokhttp3/Response;->close()V

    .end local v0    # "$this$ensureReaderExists_u24lambda_u2448":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v10    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    goto :goto_1b

    :catchall_c
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 978
    :goto_1b
    :try_start_13
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    move-object v10, v0

    .local v10, "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v12, 0x0

    .line 979
    .local v12, "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    invoke-direct {v10}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v13, Lokhttp3/Request$Builder;

    invoke-direct {v13}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v13, v7}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v13

    invoke-virtual {v13}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v13

    invoke-virtual {v0, v13}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/io/Closeable;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    :try_start_14
    move-object v0, v13

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v14, 0x0

    .line 980
    .local v14, "$i$a$-use-CccamAndOscamService$ensureReaderExists$nowOk$1$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v15
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_e

    if-eqz v15, :cond_2d

    :try_start_15
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v15

    if-eqz v15, :cond_28

    invoke-virtual {v15}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v15

    goto :goto_1c

    :cond_28
    const/4 v15, 0x0

    :goto_1c
    if-nez v15, :cond_29

    move-object/from16 v15, v18

    :cond_29
    invoke-static {v15}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v15

    invoke-virtual {v15, v9}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v15

    invoke-static {v15, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 1147
    .local v16, "$i$f$any":I
    instance-of v8, v15, Ljava/util/Collection;

    if-eqz v8, :cond_2a

    move-object v8, v15

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2a

    move-object/from16 v25, v0

    const/4 v8, 0x0

    goto :goto_1e

    .line 1148
    :cond_2a
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1d
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_2c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    check-cast v23, Lorg/jsoup/nodes/Element;

    move-object/from16 v24, v23

    .local v24, "it":Lorg/jsoup/nodes/Element;
    const/16 v23, 0x0

    .line 980
    .local v23, "$i$a$-any-CccamAndOscamService$ensureReaderExists$nowOk$1$1$1":I
    move-object/from16 v25, v0

    move-object/from16 v0, v24

    .end local v24    # "it":Lorg/jsoup/nodes/Element;
    .local v0, "it":Lorg/jsoup/nodes/Element;
    .local v25, "resp":Lokhttp3/Response;
    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_d

    .line 1148
    .end local v0    # "it":Lorg/jsoup/nodes/Element;
    .end local v23    # "$i$a$-any-CccamAndOscamService$ensureReaderExists$nowOk$1$1$1":I
    if-nez v1, :cond_2b

    const/4 v8, 0x1

    goto :goto_1e

    :cond_2b
    move-object/from16 v1, p1

    move-object/from16 v0, v25

    goto :goto_1d

    .line 1149
    .end local v22    # "element$iv":Ljava/lang/Object;
    .end local v25    # "resp":Lokhttp3/Response;
    .local v0, "resp":Lokhttp3/Response;
    :cond_2c
    move-object/from16 v25, v0

    .end local v0    # "resp":Lokhttp3/Response;
    .restart local v25    # "resp":Lokhttp3/Response;
    const/4 v8, 0x0

    .end local v15    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$any":I
    :goto_1e
    if-eqz v8, :cond_2e

    const/4 v8, 0x1

    goto :goto_1f

    .line 979
    .end local v14    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$nowOk$1$1":I
    .end local v25    # "resp":Lokhttp3/Response;
    :catchall_d
    move-exception v0

    move-object v8, v0

    const/4 v1, 0x0

    goto :goto_20

    .line 980
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v14    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$nowOk$1$1":I
    :cond_2d
    move-object/from16 v25, v0

    .line 1149
    .end local v0    # "resp":Lokhttp3/Response;
    .restart local v25    # "resp":Lokhttp3/Response;
    :cond_2e
    const/4 v8, 0x0

    .line 980
    :goto_1f
    nop

    .line 979
    .end local v14    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$nowOk$1$1":I
    .end local v25    # "resp":Lokhttp3/Response;
    const/4 v1, 0x0

    :try_start_16
    invoke-static {v13, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v10    # "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 978
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_10

    goto :goto_22

    .line 979
    .restart local v10    # "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    :catchall_e
    move-exception v0

    const/4 v1, 0x0

    move-object v8, v0

    .end local v3    # "createdAfterPost":Z
    .end local v6    # "getUrl":Ljava/lang/String;
    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v10    # "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    :goto_20
    :try_start_17
    throw v8
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_f

    .restart local v3    # "createdAfterPost":Z
    .restart local v6    # "getUrl":Ljava/lang/String;
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v10    # "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .restart local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    .restart local v19    # "exists":Z
    .restart local v20    # "readersHtml":Ljava/lang/String;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_f
    move-exception v0

    move-object v14, v0

    :try_start_18
    invoke-static {v13, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "createdAfterPost":Z
    .end local v6    # "getUrl":Ljava/lang/String;
    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    throw v14
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_10

    .line 978
    .end local v10    # "$this$ensureReaderExists_u24lambda_u2451":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v12    # "$i$a$-runCatching-CccamAndOscamService$ensureReaderExists$nowOk$1":I
    .restart local v3    # "createdAfterPost":Z
    .restart local v6    # "getUrl":Ljava/lang/String;
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .restart local v19    # "exists":Z
    .restart local v20    # "readersHtml":Ljava/lang/String;
    .restart local v21    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_10
    move-exception v0

    goto :goto_21

    :catchall_11
    move-exception v0

    const/4 v1, 0x0

    :goto_21
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 982
    :goto_22
    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2f

    move-object v0, v10

    :cond_2f
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 978
    nop

    .line 983
    .local v0, "nowOk":Z
    if-eqz v0, :cond_30

    goto :goto_23

    :cond_30
    move-object/from16 v1, p1

    const/4 v8, 0x1

    goto/16 :goto_1a

    .line 986
    .end local v0    # "nowOk":Z
    .end local v6    # "getUrl":Ljava/lang/String;
    :cond_31
    :goto_23
    return-void

    .line 926
    .end local v3    # "createdAfterPost":Z
    .end local v11    # "addForm":Lorg/jsoup/nodes/Element;
    .end local v19    # "exists":Z
    .end local v20    # "readersHtml":Ljava/lang/String;
    .end local v21    # "doc":Lorg/jsoup/nodes/Document;
    .local v0, "resp":Lokhttp3/Response;
    .local v8, "exists":Z
    .local v10, "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    :cond_32
    move/from16 v19, v8

    .end local v8    # "exists":Z
    .restart local v19    # "exists":Z
    :try_start_19
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u062e\u0637\u0627 \u062f\u0631 \u0628\u0627\u0632 \u06a9\u0631\u062f\u0646 \u062a\u0628 Readers: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v19    # "exists":Z
    .end local p1    # "label":Ljava/lang/String;
    throw v1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_12

    .line 925
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v10    # "$i$a$-use-CccamAndOscamService$ensureReaderExists$readersHtml$1":I
    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v19    # "exists":Z
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_12
    move-exception v0

    move-object v1, v0

    goto :goto_24

    .end local v19    # "exists":Z
    .restart local v8    # "exists":Z
    :catchall_13
    move-exception v0

    move/from16 v19, v8

    move-object v1, v0

    .end local v7    # "checkUrl":Ljava/lang/String;
    .end local v8    # "exists":Z
    .end local p1    # "label":Ljava/lang/String;
    :goto_24
    :try_start_1a
    throw v1
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_14

    .restart local v7    # "checkUrl":Ljava/lang/String;
    .restart local v19    # "exists":Z
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_14
    move-exception v0

    move-object v2, v0

    invoke-static {v9, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final fetchFromSite(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 14
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "onLog"    # Lkotlin/jvm/functions/Function1;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/cccamautoupdater/ScrapeOutcome;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 657
    const/4 v0, 0x0

    .line 1126
    .local v0, "$i$f$suspendCancellableCoroutine":I
    move-object/from16 v1, p3

    .local v1, "uCont$iv":Lkotlin/coroutines/Continuation;
    const/4 v2, 0x0

    .line 1127
    .local v2, "$i$a$-suspendCoroutineUninterceptedOrReturn-CancellableContinuationKt$suspendCancellableCoroutine$2$iv":I
    new-instance v3, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {v1}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 1133
    .local v3, "cancellable$iv":Lkotlinx/coroutines/CancellableContinuationImpl;
    invoke-virtual {v3}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 1134
    move-object v10, v3

    check-cast v10, Lkotlinx/coroutines/CancellableContinuation;

    .local v10, "cont":Lkotlinx/coroutines/CancellableContinuation;
    const/4 v11, 0x0

    .line 658
    .local v11, "$i$a$-suspendCancellableCoroutine-CccamAndOscamService$fetchFromSite$2":I
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    move-object v12, v4

    .line 659
    .local v12, "handler":Landroid/os/Handler;
    new-instance v13, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchFromSite$2$1;

    move-object v4, v13

    move-object v5, p0

    move-object v6, v12

    move-object v7, p1

    move-object/from16 v8, p2

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchFromSite$2$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Landroid/os/Handler;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v13, Ljava/lang/Runnable;

    invoke-virtual {v12, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 828
    nop

    .line 1134
    .end local v10    # "cont":Lkotlinx/coroutines/CancellableContinuation;
    .end local v11    # "$i$a$-suspendCancellableCoroutine-CccamAndOscamService$fetchFromSite$2":I
    .end local v12    # "handler":Landroid/os/Handler;
    nop

    .line 1135
    invoke-virtual {v3}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object v1

    .line 1126
    .end local v1    # "uCont$iv":Lkotlin/coroutines/Continuation;
    .end local v2    # "$i$a$-suspendCoroutineUninterceptedOrReturn-CancellableContinuationKt$suspendCancellableCoroutine$2$iv":I
    .end local v3    # "cancellable$iv":Lkotlinx/coroutines/CancellableContinuationImpl;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    .line 1136
    :cond_0
    nop

    .line 828
    .end local v0    # "$i$f$suspendCancellableCoroutine":I
    return-object v1
.end method

.method private final getClient()Lokhttp3/OkHttpClient;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->client$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final getPrefs()Landroid/content/SharedPreferences;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->prefs$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private final getScrapedMap()Lorg/json/JSONObject;
    .locals 4

    .line 201
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "scraped_map_json"

    const-string v2, "{}"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    .line 202
    .local v0, "raw":Ljava/lang/String;
    :cond_0
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 1107
    .local v1, "$this$getScrapedMap_u24lambda_u245":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v2, 0x0

    .line 202
    .local v2, "$i$a$-runCatching-CccamAndOscamService$getScrapedMap$1":I
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .end local v1    # "$this$getScrapedMap_u24lambda_u245":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v2    # "$i$a$-runCatching-CccamAndOscamService$getScrapedMap$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v1, v2

    :cond_1
    check-cast v1, Lorg/json/JSONObject;

    return-object v1
.end method

.method private final isFreshUnder0h(Ljava/lang/String;)Z
    .locals 10
    .param p1, "serverId"    # Ljava/lang/String;

    .line 191
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->pruneExpiredCache24h(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 192
    .local v0, "map":Lorg/json/JSONObject;
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 193
    .local v1, "obj":Lorg/json/JSONObject;
    :cond_0
    const-string v3, "fetchedAt"

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 194
    .local v6, "ts":J
    cmp-long v3, v6, v4

    if-gtz v3, :cond_1

    return v2

    .line 195
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v6

    .line 196
    .local v3, "age":J
    iget-wide v8, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->ttl13HoursMs:J

    cmp-long v5, v3, v8

    if-lez v5, :cond_2

    return v2

    .line 197
    :cond_2
    invoke-virtual {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v5

    if-eqz v5, :cond_3

    const/4 v2, 0x1

    :cond_3
    return v2
.end method

.method private final parseOscamData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;
    .locals 24
    .param p1, "text"    # Ljava/lang/String;

    .line 831
    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "\r"

    const-string v2, "\n"

    const/4 v3, 0x0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 846
    .local v0, "cleanText":Ljava/lang/String;
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?im)(?:^|\\s)C:\\s+([A-Za-z0-9.-]+\\.[A-Za-z0-9.-]+)\\s+(\\d{2,5})\\s+([A-Za-z0-9._-]+)(?:\\s+([A-Za-z0-9._-]+))?"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 847
    .local v1, "cLineRe":Lkotlin/text/Regex;
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v2

    .line 848
    .local v2, "cMatch":Lkotlin/text/MatchResult;
    const/4 v6, 0x3

    const-string v7, ","

    const/4 v8, 0x4

    const/4 v9, 0x1

    if-eqz v2, :cond_2

    .line 849
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    .line 850
    .local v10, "host":Ljava/lang/String;
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 851
    .local v11, "port":Ljava/lang/String;
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    .line 852
    .local v12, "cUser":Ljava/lang/String;
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    invoke-static {v13, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-eqz v13, :cond_1

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_1

    move-object v14, v13

    .line 1107
    .local v14, "it":Ljava/lang/String;
    const/4 v15, 0x0

    .line 852
    .local v15, "$i$a$-takeIf-CccamAndOscamService$parseOscamData$cPass$1":I
    move-object/from16 v16, v14

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_0

    invoke-static {v14}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_0

    move v14, v9

    goto :goto_0

    :cond_0
    move v14, v3

    .end local v14    # "it":Ljava/lang/String;
    .end local v15    # "$i$a$-takeIf-CccamAndOscamService$parseOscamData$cPass$1":I
    :goto_0
    if-eqz v14, :cond_1

    move-object/from16 v16, v13

    goto :goto_1

    :cond_1
    move-object/from16 v16, v5

    .line 853
    .local v16, "cPass":Ljava/lang/String;
    :goto_1
    invoke-static {v10}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_2

    invoke-static {v12}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_2

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v13, v4, :cond_2

    .line 854
    new-instance v3, Lcom/example/cccamautoupdater/OscamLineData;

    .line 855
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 856
    nop

    .line 857
    nop

    .line 854
    const/16 v21, 0x78

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v13, v3

    move-object v15, v12

    invoke-direct/range {v13 .. v22}, Lcom/example/cccamautoupdater/OscamLineData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 877
    .end local v10    # "host":Ljava/lang/String;
    .end local v11    # "port":Ljava/lang/String;
    .end local v12    # "cUser":Ljava/lang/String;
    .end local v16    # "cPass":Ljava/lang/String;
    :cond_2
    new-array v10, v8, [Ljava/lang/String;

    const-string v11, "device"

    aput-object v11, v10, v3

    const-string v11, "host"

    aput-object v11, v10, v9

    const-string v11, "server"

    aput-object v11, v10, v4

    const-string v11, "hostname"

    aput-object v11, v10, v6

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-static {v0, v10, v3, v8, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$cleanKeyValue$default(Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 878
    .local v10, "devRaw":Ljava/lang/String;
    const-string v11, "port"

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-static {v0, v11, v3, v8, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$cleanKeyValue$default(Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    .local v11, "pStr":Ljava/lang/String;
    const/4 v12, 0x0

    .line 879
    .local v12, "$i$a$-let-CccamAndOscamService$parseOscamData$portRaw$1":I
    new-instance v13, Lkotlin/text/Regex;

    const-string v14, "\\b(\\d{2,5})\\b"

    invoke-direct {v13, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v14, v11

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v13, v14, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v13

    if-eqz v13, :cond_3

    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_3

    invoke-static {v13, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v13, v5

    .line 878
    .end local v11    # "pStr":Ljava/lang/String;
    .end local v12    # "$i$a$-let-CccamAndOscamService$parseOscamData$portRaw$1":I
    :goto_2
    goto :goto_3

    :cond_4
    move-object v13, v5

    :goto_3
    move-object v15, v13

    .line 881
    .local v15, "portRaw":Ljava/lang/String;
    new-array v6, v6, [Ljava/lang/String;

    const-string v11, "user"

    aput-object v11, v6, v3

    const-string v11, "username"

    aput-object v11, v6, v9

    const-string v11, "login"

    aput-object v11, v6, v4

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v0, v6, v3, v8, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$cleanKeyValue$default(Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 882
    .local v6, "userVal":Ljava/lang/String;
    new-array v11, v4, [Ljava/lang/String;

    const-string v12, "password"

    aput-object v12, v11, v3

    const-string v12, "pass"

    aput-object v12, v11, v9

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-static {v0, v11, v3, v8, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$cleanKeyValue$default(Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 884
    .local v8, "passVal":Ljava/lang/String;
    nop

    .line 885
    if-eqz v10, :cond_7

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    move-object v12, v7

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    const-string v12, ":"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    goto :goto_4

    :cond_5
    move-object v9, v15

    goto :goto_5

    .line 886
    :cond_6
    :goto_4
    const/16 v16, 0x4

    const/16 v17, 0x0

    const-string v12, ":"

    const-string v13, ","

    const/4 v14, 0x0

    move-object v11, v10

    move-object v9, v15

    .end local v15    # "portRaw":Ljava/lang/String;
    .local v9, "portRaw":Ljava/lang/String;
    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    new-instance v12, Lkotlin/text/Regex;

    const-string v13, "[ \t]*,[ \t]*"

    invoke-direct {v12, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11, v7}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    .line 885
    .end local v9    # "portRaw":Ljava/lang/String;
    .restart local v15    # "portRaw":Ljava/lang/String;
    :cond_7
    move-object v9, v15

    .line 887
    .end local v15    # "portRaw":Ljava/lang/String;
    .restart local v9    # "portRaw":Ljava/lang/String;
    :goto_5
    if-eqz v10, :cond_8

    if-eqz v9, :cond_8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    .line 888
    :cond_8
    move-object v7, v5

    .line 884
    :goto_6
    nop

    .line 891
    .local v7, "finalDevice":Ljava/lang/String;
    if-eqz v7, :cond_12

    invoke-static {v7}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_12

    if-eqz v6, :cond_12

    invoke-static {v6}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9

    goto/16 :goto_b

    .line 895
    :cond_9
    new-instance v11, Lkotlin/text/Regex;

    const-string v12, "(?im)^[ \t]*group[ \t]*=[ \t]*([0-9]+)[ \t]*$"

    invoke-direct {v11, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v11

    const-string v12, "1"

    if-eqz v11, :cond_b

    invoke-interface {v11}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_b

    const/4 v13, 0x1

    invoke-static {v11, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_a

    goto :goto_7

    :cond_a
    move-object/from16 v20, v11

    goto :goto_8

    :cond_b
    :goto_7
    move-object/from16 v20, v12

    .line 896
    .local v20, "group":Ljava/lang/String;
    :goto_8
    new-instance v11, Lkotlin/text/Regex;

    const-string v13, "(?im)^[ \t]*cccversion[ \t]*=[ \t]*([0-9.]+)[ \t]*$"

    invoke-direct {v11, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v11, v13, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v11

    if-eqz v11, :cond_c

    invoke-interface {v11}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_c

    const/4 v13, 0x1

    invoke-static {v11, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_d

    :cond_c
    const-string v11, "2.3.0"

    :cond_d
    move-object/from16 v21, v11

    .line 897
    .local v21, "ver":Ljava/lang/String;
    new-instance v11, Lkotlin/text/Regex;

    const-string v13, "(?im)^[ \t]*cccmaxhops[ \t]*=[ \t]*([0-9]+)[ \t]*$"

    invoke-direct {v11, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v11, v13, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v11

    if-eqz v11, :cond_e

    invoke-interface {v11}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v11

    if-eqz v11, :cond_e

    const/4 v13, 0x1

    invoke-static {v11, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_f

    :cond_e
    const-string v11, "2"

    :cond_f
    move-object/from16 v22, v11

    .line 898
    .local v22, "hops":Ljava/lang/String;
    new-instance v11, Lkotlin/text/Regex;

    const-string v13, "(?im)^[ \t]*ccckeepalive[ \t]*=[ \t]*([01])[ \t]*$"

    invoke-direct {v11, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v11, v13, v3, v4, v5}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-eqz v3, :cond_11

    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_11

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_10

    goto :goto_9

    :cond_10
    move-object/from16 v23, v3

    goto :goto_a

    :cond_11
    :goto_9
    move-object/from16 v23, v12

    .line 900
    .local v23, "keepAlive":Ljava/lang/String;
    :goto_a
    new-instance v3, Lcom/example/cccamautoupdater/OscamLineData;

    .line 901
    nop

    .line 902
    nop

    .line 903
    nop

    .line 904
    nop

    .line 905
    nop

    .line 906
    nop

    .line 907
    nop

    .line 900
    move-object/from16 v16, v3

    move-object/from16 v17, v7

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    invoke-direct/range {v16 .. v23}, Lcom/example/cccamautoupdater/OscamLineData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    .line 892
    .end local v20    # "group":Ljava/lang/String;
    .end local v21    # "ver":Ljava/lang/String;
    .end local v22    # "hops":Ljava/lang/String;
    .end local v23    # "keepAlive":Ljava/lang/String;
    :cond_12
    :goto_b
    return-object v5
.end method

.method private static final parseOscamData$cleanKeyValue(Ljava/lang/String;Ljava/util/List;Z)Ljava/lang/String;
    .locals 13
    .param p0, "cleanText"    # Ljava/lang/String;
    .param p1, "keys"    # Ljava/util/List;
    .param p2, "allowSpaces"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 863
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    const-string v1, "|"

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v7, 0x3e

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v8}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 864
    .local v0, "joined":Ljava/lang/String;
    new-instance v1, Lkotlin/text/Regex;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(?im)^[ \t]*(?:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")[ \t]*[:=][ \t]*([^\r\n#;]+)$"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 865
    .local v1, "re":Lkotlin/text/Regex;
    move-object v2, p0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlin/text/MatchResult;

    .line 866
    .local v6, "m":Lkotlin/text/MatchResult;
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_1

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_1
    move-object v7, v5

    :goto_1
    const-string v8, ""

    if-nez v7, :cond_2

    move-object v7, v8

    .line 867
    .local v7, "raw1":Ljava/lang/String;
    :cond_2
    new-array v9, v4, [C

    fill-array-data v9, :array_0

    invoke-static {v7, v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v9

    .line 868
    .local v9, "v":Ljava/lang/String;
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_0

    invoke-static {v9}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_0

    .line 869
    :cond_3
    if-nez p2, :cond_5

    .line 870
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    new-instance v11, Lkotlin/text/Regex;

    const-string v12, "[ \t]+"

    invoke-direct {v11, v12}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10, v3}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v10

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-nez v10, :cond_4

    goto :goto_2

    :cond_4
    move-object v8, v10

    :goto_2
    move-object v9, v8

    .line 872
    :cond_5
    move-object v8, v9

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-static {v9}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$isJunkValue(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    return-object v9

    .line 874
    .end local v6    # "m":Lkotlin/text/MatchResult;
    .end local v7    # "raw1":Ljava/lang/String;
    .end local v9    # "v":Ljava/lang/String;
    :cond_6
    return-object v5

    nop

    :array_0
    .array-data 2
        0x22s
        0x27s
    .end array-data
.end method

.method static synthetic parseOscamData$cleanKeyValue$default(Ljava/lang/String;Ljava/util/List;ZILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 862
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-static {p0, p1, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService;->parseOscamData$cleanKeyValue(Ljava/lang/String;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final parseOscamData$isJunkValue(Ljava/lang/String;)Z
    .locals 14
    .param p0, "v"    # Ljava/lang/String;

    .line 834
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 835
    .local v0, "low":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 837
    :cond_0
    const/16 v1, 0x13

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "0.0.0.0"

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const-string v3, "localhost"

    aput-object v3, v1, v2

    const-string v3, "127.0.0.1"

    const/4 v5, 0x2

    aput-object v3, v1, v5

    .line 838
    const-string v3, "http"

    const/4 v6, 0x3

    aput-object v3, v1, v6

    .line 837
    nop

    .line 838
    const-string v3, "uptime"

    const/4 v6, 0x4

    aput-object v3, v1, v6

    .line 837
    nop

    .line 838
    const-string v3, "review"

    const/4 v6, 0x5

    aput-object v3, v1, v6

    .line 837
    nop

    .line 838
    const-string v3, "visa"

    const/4 v6, 0x6

    aput-object v3, v1, v6

    .line 837
    nop

    .line 838
    const-string v3, "paypal"

    const/4 v6, 0x7

    aput-object v3, v1, v6

    .line 837
    nop

    .line 838
    const-string v3, "mastercard"

    const/16 v6, 0x8

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "generator"

    const/16 v6, 0x9

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "recommended"

    const/16 v6, 0xa

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "premium"

    const/16 v6, 0xb

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "usd"

    const/16 v6, 0xc

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "eur"

    const/16 v6, 0xd

    aput-object v3, v1, v6

    .line 837
    nop

    .line 839
    const-string v3, "price"

    const/16 v6, 0xe

    aput-object v3, v1, v6

    .line 837
    nop

    .line 840
    const-string v3, "renewal"

    const/16 v6, 0xf

    aput-object v3, v1, v6

    .line 837
    nop

    .line 840
    const-string v3, "support"

    const/16 v6, 0x10

    aput-object v3, v1, v6

    .line 837
    nop

    .line 840
    const-string v3, "instant activation"

    const/16 v6, 0x11

    aput-object v3, v1, v6

    .line 837
    nop

    .line 840
    const-string v3, "test line"

    const/16 v6, 0x12

    aput-object v3, v1, v6

    .line 837
    nop

    .line 836
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 842
    .local v1, "badTokens":Ljava/util/List;
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1154
    .local v6, "$i$f$any":I
    instance-of v7, v3, Ljava/util/Collection;

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    move-object v7, v3

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    move v3, v4

    goto :goto_0

    .line 1155
    :cond_1
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    .local v10, "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 842
    .local v11, "$i$a$-any-CccamAndOscamService$parseOscamData$isJunkValue$1":I
    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;

    move-object v13, v10

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v4, v5, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    .line 1155
    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-any-CccamAndOscamService$parseOscamData$isJunkValue$1":I
    if-eqz v10, :cond_2

    move v3, v2

    goto :goto_0

    .line 1156
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_3
    move v3, v4

    .line 842
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$any":I
    :goto_0
    if-nez v3, :cond_5

    move-object v3, p0

    check-cast v3, Ljava/lang/CharSequence;

    const-string v6, "$"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v3, v6, v4, v5, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_1

    .line 843
    :cond_4
    return v4

    .line 842
    :cond_5
    :goto_1
    return v2
.end method

.method private final pruneExpiredCache24h(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 13
    .param p1, "map"    # Lorg/json/JSONObject;

    .line 178
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 179
    .local v0, "now":J
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, "keys(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v2

    .line 180
    .local v2, "keys":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 181
    .local v4, "k":Ljava/lang/String;
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 182
    .local v5, "obj":Lorg/json/JSONObject;
    :cond_1
    const-string v6, "fetchedAt"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 183
    .local v9, "ts":J
    cmp-long v6, v9, v7

    if-lez v6, :cond_2

    sub-long v6, v0, v9

    iget-wide v11, p0, Lcom/example/cccamautoupdater/CccamAndOscamService;->cache24HoursMs:J

    cmp-long v6, v6, v11

    if-lez v6, :cond_0

    .line 184
    :cond_2
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_0

    .line 187
    .end local v4    # "k":Ljava/lang/String;
    .end local v5    # "obj":Lorg/json/JSONObject;
    .end local v9    # "ts":J
    :cond_3
    return-object p1
.end method

.method public static synthetic pushCachedToOscam-0E7RQCE$default(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 363
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_0

    .line 365
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    .line 363
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService;->pushCachedToOscam-0E7RQCE(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final runScrapeOnly-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;

    iget v2, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    move-object v0, v1

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    move-object v0, v1

    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v3, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->result:Ljava/lang/Object;

    .local v3, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 305
    iget v4, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    const/4 v5, 0x1

    packed-switch v4, :pswitch_data_0

    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v3    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v3    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v0, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .local v0, "failedList":Ljava/util/List;
    iget-object v4, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    .local v4, "fetchedNow":Ljava/util/List;
    iget-object v6, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    .local v6, "skipped":Ljava/util/List;
    iget-object v7, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/jvm/functions/Function1;

    .local v7, "logTimed":Lkotlin/jvm/functions/Function1;
    :try_start_0
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v3

    check-cast v8, Lkotlin/Result;

    invoke-virtual {v8}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    goto/16 :goto_4

    .end local v0    # "failedList":Ljava/util/List;
    .end local v4    # "fetchedNow":Ljava/util/List;
    .end local v6    # "skipped":Ljava/util/List;
    .end local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    :pswitch_1
    iget-object v4, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$6:Ljava/lang/Object;

    check-cast v4, Lcom/example/cccamautoupdater/ServerSource;

    .local v4, "srv":Lcom/example/cccamautoupdater/ServerSource;
    iget-object v6, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    iget-object v7, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    .local v7, "failedList":Ljava/util/List;
    iget-object v8, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    .local v8, "fetchedNow":Ljava/util/List;
    iget-object v9, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    .local v9, "skipped":Ljava/util/List;
    iget-object v10, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lkotlin/jvm/functions/Function1;

    .local v10, "logTimed":Lkotlin/jvm/functions/Function1;
    iget-object v11, v1, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v11, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :try_start_1
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object v12, v11

    move-object v11, v8

    move-object v8, v10

    move-object v10, v4

    move-object v4, v1

    move-object v1, v0

    move-object v0, v7

    move-object v7, v6

    move-object v6, v3

    goto/16 :goto_2

    .end local v4    # "srv":Lcom/example/cccamautoupdater/ServerSource;
    .end local v7    # "failedList":Ljava/util/List;
    .end local v8    # "fetchedNow":Ljava/util/List;
    .end local v9    # "skipped":Ljava/util/List;
    .end local v10    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v11    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :pswitch_2
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p0

    .local v4, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    move-object/from16 v6, p1

    .line 306
    .local v6, "logTimed":Lkotlin/jvm/functions/Function1;
    nop

    .line 307
    :try_start_2
    invoke-virtual {v4}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getServers()Ljava/util/List;

    move-result-object v7

    .line 308
    .local v7, "servers":Ljava/util/List;
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 309
    .end local v4    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v6    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v7    # "servers":Ljava/util/List;
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "\u0635\u0641 \u062e\u0627\u0644\u06cc \u0627\u0633\u062a\u061b \u0627\u0628\u062a\u062f\u0627 \u06cc\u06a9 \u0633\u0627\u06cc\u062a \u0627\u0636\u0627\u0641\u0647 \u06a9\u0646\u06cc\u062f"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 312
    .restart local v4    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v6    # "logTimed":Lkotlin/jvm/functions/Function1;
    .restart local v7    # "servers":Ljava/util/List;
    :cond_1
    invoke-direct {v4}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v8

    invoke-direct {v4, v8}, Lcom/example/cccamautoupdater/CccamAndOscamService;->pruneExpiredCache24h(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v8

    .local v8, "pruned":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 313
    .local v9, "$i$a$-let-CccamAndOscamService$runScrapeOnly$2":I
    invoke-direct {v4}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "scraped_map_json"

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 314
    nop

    .line 312
    .end local v8    # "pruned":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-let-CccamAndOscamService$runScrapeOnly$2":I
    nop

    .line 316
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 317
    .local v8, "skipped":Ljava/util/List;
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 318
    .local v9, "fetchedNow":Ljava/util/List;
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    .line 320
    .local v10, "failedList":Ljava/util/List;
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v7, v6

    move-object v6, v11

    move-object v11, v4

    move-object v4, v3

    move-object v3, v1

    move-object v1, v0

    move-object v0, v10

    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v6    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v10    # "failedList":Ljava/util/List;
    .restart local v0    # "failedList":Ljava/util/List;
    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    .local v4, "$result":Ljava/lang/Object;
    .local v7, "logTimed":Lkotlin/jvm/functions/Function1;
    .restart local v11    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :goto_1
    :try_start_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/example/cccamautoupdater/ServerSource;

    .line 321
    .local v10, "srv":Lcom/example/cccamautoupdater/ServerSource;
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getId()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/example/cccamautoupdater/CccamAndOscamService;->isFreshUnder0h(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 322
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 323
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " \u062f\u0631 \u062d\u0627\u0644 \u0628\u0631\u0631\u0633\u06cc \u0645\u062c\u062f\u062f \u0628\u062f\u0648\u0646 \u0645\u062d\u062f\u0648\u062f\u06cc\u062a \u0632\u0645\u0627\u0646\u06cc..."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    goto :goto_1

    .line 326
    :cond_2
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u062f\u0631\u06cc\u0627\u0641\u062a \u06a9\u062f \u0627\u0632 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "..."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v7, v12}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getUrl()Ljava/lang/String;

    move-result-object v12

    iput-object v11, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$0:Ljava/lang/Object;

    iput-object v7, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$1:Ljava/lang/Object;

    iput-object v8, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$2:Ljava/lang/Object;

    iput-object v9, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$3:Ljava/lang/Object;

    iput-object v0, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$4:Ljava/lang/Object;

    iput-object v6, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$5:Ljava/lang/Object;

    iput-object v10, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$6:Ljava/lang/Object;

    iput v5, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    invoke-direct {v11, v12, v7, v3}, Lcom/example/cccamautoupdater/CccamAndOscamService;->fetchFromSite(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    if-ne v12, v1, :cond_3

    .line 305
    return-object v1

    .line 327
    :cond_3
    move-object/from16 v22, v4

    move-object v4, v3

    move-object v3, v12

    move-object v12, v11

    move-object v11, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v22

    .line 305
    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    .local v4, "$continuation":Lkotlin/coroutines/Continuation;
    .local v6, "$result":Ljava/lang/Object;
    .local v8, "logTimed":Lkotlin/jvm/functions/Function1;
    .local v9, "skipped":Ljava/util/List;
    .local v11, "fetchedNow":Ljava/util/List;
    .local v12, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :goto_2
    :try_start_4
    check-cast v3, Lcom/example/cccamautoupdater/ScrapeOutcome;

    .line 328
    .local v3, "outcome":Lcom/example/cccamautoupdater/ScrapeOutcome;
    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getData()Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v13

    if-eqz v13, :cond_5

    .line 329
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getData()Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v14

    invoke-direct {v12, v13, v14}, Lcom/example/cccamautoupdater/CccamAndOscamService;->saveScrapedData(Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V

    .line 330
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getData()Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v14

    invoke-virtual {v14}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v13, v14}, Lcom/example/cccamautoupdater/CccamAndOscamService;->saveLastUser(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getData()Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v14

    invoke-virtual {v14}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_4

    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getData()Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v14

    invoke-virtual {v14}, Lcom/example/cccamautoupdater/OscamLineData;->getDevice()Ljava/lang/String;

    move-result-object v14

    .end local v3    # "outcome":Lcom/example/cccamautoupdater/ScrapeOutcome;
    if-nez v14, :cond_4

    const-string v14, "OK"

    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, "("

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, ")"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v3

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " \u062f\u0631\u06cc\u0627\u0641\u062a \u0648 \u062f\u0631 \u06a9\u0634 \u0630\u062e\u06cc\u0631\u0647 \u0634\u062f."

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 334
    .restart local v3    # "outcome":Lcom/example/cccamautoupdater/ScrapeOutcome;
    :cond_5
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v3}, Lcom/example/cccamautoupdater/ScrapeOutcome;->getDebugInfo()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, ": "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 335
    nop

    .end local v3    # "outcome":Lcom/example/cccamautoupdater/ScrapeOutcome;
    invoke-virtual {v10}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v3

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0646\u0627\u0645\u0648\u0641\u0642 \u062f\u0631 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, " \u2014 \u0645\u06cc\u062a\u0648\u0627\u0646\u06cc\u062f \u0628\u0627 \u0646\u062a \u062f\u06cc\u06af\u0631 \u06cc\u0627 \u062f\u06a9\u0645\u0647 \u0627\u062f\u0627\u0645\u0647 \u062a\u0644\u0627\u0634 \u06a9\u0646\u06cc\u062f."

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 320
    .end local v10    # "srv":Lcom/example/cccamautoupdater/ServerSource;
    :goto_3
    move-object v3, v4

    move-object v4, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v11

    move-object v11, v12

    goto/16 :goto_1

    .line 358
    .end local v0    # "failedList":Ljava/util/List;
    .end local v8    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v9    # "skipped":Ljava/util/List;
    .end local v11    # "fetchedNow":Ljava/util/List;
    .end local v12    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :catch_0
    move-exception v0

    move-object v1, v4

    move-object v3, v6

    goto/16 :goto_8

    .line 339
    .end local v6    # "$result":Ljava/lang/Object;
    .restart local v0    # "failedList":Ljava/util/List;
    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    .local v4, "$result":Ljava/lang/Object;
    .restart local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    .local v8, "skipped":Ljava/util/List;
    .local v9, "fetchedNow":Ljava/util/List;
    .local v11, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    :cond_6
    :try_start_5
    const-string v6, "\u0645\u0631\u062d\u0644\u0647 \u062f\u0631\u06cc\u0627\u0641\u062a \u0645\u062a\u0648\u0642\u0641 \u0634\u062f. \u062f\u0631 \u062d\u0627\u0644 \u0628\u0631\u0648\u0632\u0631\u0633\u0627\u0646\u06cc \u0641\u0648\u0631\u06cc \u0631\u06cc\u062f\u0631 \u0628\u0627 \u06a9\u062f\u0647\u0627\u06cc \u062f\u0631\u06cc\u0627\u0641\u062a\u200c\u0634\u062f\u0647..."

    invoke-interface {v7, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    iput-object v7, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$0:Ljava/lang/Object;

    iput-object v8, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$1:Ljava/lang/Object;

    iput-object v9, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$2:Ljava/lang/Object;

    iput-object v0, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$3:Ljava/lang/Object;

    const/4 v6, 0x0

    iput-object v6, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$4:Ljava/lang/Object;

    iput-object v6, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$5:Ljava/lang/Object;

    iput-object v6, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->L$6:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/example/cccamautoupdater/CccamAndOscamService$runScrapeOnly$1;->label:I

    invoke-virtual {v11, v7, v0, v3}, Lcom/example/cccamautoupdater/CccamAndOscamService;->pushCachedToOscam-0E7RQCE(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .end local v11    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    if-ne v6, v1, :cond_7

    .line 305
    return-object v1

    .line 340
    :cond_7
    move-object v1, v3

    move-object v3, v4

    move-object v4, v9

    move-object/from16 v22, v8

    move-object v8, v6

    move-object/from16 v6, v22

    .end local v8    # "skipped":Ljava/util/List;
    .end local v9    # "fetchedNow":Ljava/util/List;
    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v3, "$result":Ljava/lang/Object;
    .local v4, "fetchedNow":Ljava/util/List;
    .local v6, "skipped":Ljava/util/List;
    :goto_4
    nop

    .line 341
    .local v8, "pushRes":Ljava/lang/Object;
    nop

    .end local v8    # "pushRes":Ljava/lang/Object;
    :try_start_6
    invoke-static {v8}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v9

    if-nez v9, :cond_8

    check-cast v8, Ljava/lang/String;

    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 342
    .local v9, "$i$a$-fold-CccamAndOscamService$runScrapeOnly$3":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0627\u0646\u062a\u0642\u0627\u0644 \u0628\u0647 OSCam: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    nop

    .end local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-fold-CccamAndOscamService$runScrapeOnly$3":I
    goto :goto_5

    .restart local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    :cond_8
    move-object v8, v9

    .local v8, "it":Ljava/lang/Throwable;
    const/4 v9, 0x0

    .line 343
    .local v9, "$i$a$-fold-CccamAndOscamService$runScrapeOnly$4":I
    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u062e\u0637\u0627\u06cc \u0627\u0646\u062a\u0642\u0627\u0644 \u0628\u0647 OSCam: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    nop

    .line 345
    .end local v7    # "logTimed":Lkotlin/jvm/functions/Function1;
    .end local v8    # "it":Ljava/lang/Throwable;
    .end local v9    # "$i$a$-fold-CccamAndOscamService$runScrapeOnly$4":I
    :goto_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object v8, v7

    .local v8, "$this$runScrapeOnly_gIAlu_s_u24lambda_u2420":Ljava/lang/StringBuilder;
    const/4 v9, 0x0

    .line 346
    .local v9, "$i$a$-buildString-CccamAndOscamService$runScrapeOnly$summary$1":I
    move-object v10, v4

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    const-string v11, " | "

    if-nez v10, :cond_9

    :try_start_7
    move-object v12, v4

    check-cast v12, Ljava/lang/Iterable;

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    const/16 v19, 0x3e

    const/16 v20, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u062f\u0631\u06cc\u0627\u0641\u062a \u062c\u062f\u06cc\u062f: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    .end local v4    # "fetchedNow":Ljava/util/List;
    :cond_9
    move-object v4, v6

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    const-string v10, "\n"

    const/4 v12, 0x0

    if-nez v4, :cond_c

    .line 348
    :try_start_8
    move-object v4, v8

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_a

    move v4, v5

    goto :goto_6

    :cond_a
    move v4, v12

    :goto_6
    if-eqz v4, :cond_b

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    :cond_b
    move-object v13, v6

    check-cast v13, Ljava/lang/Iterable;

    move-object v14, v11

    check-cast v14, Ljava/lang/CharSequence;

    const/16 v20, 0x3e

    const/16 v21, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v13 .. v21}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u062f\u0627\u0631\u0627\u06cc \u06a9\u062f \u0645\u0639\u062a\u0628\u0631 (0h): "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    .end local v6    # "skipped":Ljava/util/List;
    :cond_c
    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_f

    .line 352
    move-object v4, v8

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_d

    goto :goto_7

    :cond_d
    move v5, v12

    :goto_7
    if-eqz v5, :cond_e

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    :cond_e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0628\u0627\u0642\u06cc\u0645\u0627\u0646\u062f\u0647: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u0645\u0648\u0631\u062f"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    .end local v0    # "failedList":Ljava/util/List;
    .end local v8    # "$this$runScrapeOnly_gIAlu_s_u24lambda_u2420":Ljava/lang/StringBuilder;
    :cond_f
    nop

    .line 345
    .end local v9    # "$i$a$-buildString-CccamAndOscamService$runScrapeOnly$summary$1":I
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "toString(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    .line 355
    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1107
    const/4 v0, 0x0

    .line 355
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$runScrapeOnly$summary$2":I
    const-string v4, "\u0639\u0645\u0644\u06cc\u0627\u062a \u062f\u0631\u06cc\u0627\u0641\u062a \u067e\u0627\u06cc\u0627\u0646 \u06cc\u0627\u0641\u062a"

    move-object v0, v4

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$runScrapeOnly$summary$2":I
    :cond_10
    check-cast v0, Ljava/lang/String;

    .line 345
    nop

    .line 357
    .local v0, "summary":Ljava/lang/String;
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .end local v0    # "summary":Ljava/lang/String;
    goto :goto_9

    .line 358
    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    .local v4, "$result":Ljava/lang/Object;
    :catch_1
    move-exception v0

    move-object v1, v3

    move-object v3, v4

    goto :goto_8

    .end local v4    # "$result":Ljava/lang/Object;
    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v3, "$result":Ljava/lang/Object;
    :catch_2
    move-exception v0

    .line 359
    .local v0, "e":Ljava/lang/Exception;
    :goto_8
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 306
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_9
    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final saveLastUser(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "user"    # Ljava/lang/String;

    .line 251
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    return-void

    .line 252
    :cond_2
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "{}"

    const-string v2, "last_users_json"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v0, ""

    .line 253
    .local v0, "raw":Ljava/lang/String;
    :cond_3
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 1107
    .local v1, "$this$saveLastUser_u24lambda_u2415":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v3, 0x0

    .line 253
    .local v3, "$i$a$-runCatching-CccamAndOscamService$saveLastUser$obj$1":I
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .end local v1    # "$this$saveLastUser_u24lambda_u2415":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v3    # "$i$a$-runCatching-CccamAndOscamService$saveLastUser$obj$1":I
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_2
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v1, v3

    :cond_4
    check-cast v1, Lorg/json/JSONObject;

    .line 254
    .local v1, "obj":Lorg/json/JSONObject;
    move-object v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 255
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 256
    return-void
.end method

.method private final saveScrapedData(Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V
    .locals 5
    .param p1, "serverId"    # Ljava/lang/String;
    .param p2, "data"    # Lcom/example/cccamautoupdater/OscamLineData;

    .line 206
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v0

    .line 207
    .local v0, "map":Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 208
    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getDevice()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_0
    const-string v3, "device"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 209
    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_1
    const-string v3, "user"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 210
    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getPassword()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_2
    const-string v3, "password"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 211
    const-string v2, "group"

    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getGroup()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 212
    const-string v2, "cccVersion"

    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 213
    const-string v2, "cccMaxHops"

    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccMaxHops()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 214
    const-string v2, "cccKeepAlive"

    invoke-virtual {p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccKeepAlive()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 207
    nop

    .line 215
    .local v1, "obj":Lorg/json/JSONObject;
    const-string v2, "fetchedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 216
    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 217
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-direct {p0, v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->pruneExpiredCache24h(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "scraped_map_json"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 218
    return-void
.end method

.method private final setSingleReaderEnabled(Ljava/lang/String;Z)V
    .locals 23
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "enable"    # Z

    .line 446
    move-object/from16 v1, p1

    const-string v0, "CCcamIPTV.tv_free"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_map_galaxy
    const-string v1, "cccamiptv"
    goto :goto_map_done

    :cond_map_galaxy
    const-string v0, "CCcamGalaxy_free"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :goto_map_done
    const-string v1, "cccamgalaxy"

    :goto_map_done

    if-eqz p2, :cond_0

    const-string v0, "Enable"

    goto :goto_0

    :cond_0
    const-string v0, "Disable"

    :goto_0
    move-object v2, v0

    .line 447
    .local v2, "actionParam":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://192.168.137.4:8888/readerconfig.html?label="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "&action="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 448
    .local v4, "quickUrl":Ljava/lang/String;
    const/4 v5, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    move-object v6, v0

    .local v6, "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v7, 0x0

    .line 449
    .local v7, "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    invoke-direct {v6}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v8, Lokhttp3/Request$Builder;

    invoke-direct {v8}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v8, v4}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v8

    invoke-virtual {v0, v8}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v8

    check-cast v0, Lokhttp3/Response;

    .line 1107
    .local v0, "it":Lokhttp3/Response;
    const/4 v9, 0x0

    .line 449
    .local v9, "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$quickOk$1$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Lokhttp3/Response;
    .end local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$quickOk$1$1":I
    :try_start_2
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v6    # "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v7    # "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 448
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 449
    .restart local v6    # "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v7    # "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    :catchall_0
    move-exception v0

    move-object v9, v0

    .end local v2    # "actionParam":Ljava/lang/String;
    .end local v4    # "quickUrl":Ljava/lang/String;
    .end local v6    # "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v7    # "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    :try_start_3
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v2    # "actionParam":Ljava/lang/String;
    .restart local v4    # "quickUrl":Ljava/lang/String;
    .restart local v6    # "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .restart local v7    # "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :catchall_1
    move-exception v0

    move-object v10, v0

    :try_start_4
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "actionParam":Ljava/lang/String;
    .end local v4    # "quickUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    throw v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 448
    .end local v6    # "$this$setSingleReaderEnabled_u24lambda_u2423":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v7    # "$i$a$-runCatching-CccamAndOscamService$setSingleReaderEnabled$quickOk$1":I
    .restart local v2    # "actionParam":Ljava/lang/String;
    .restart local v4    # "quickUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :catchall_2
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 450
    :goto_1
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    move-object v0, v7

    :cond_1
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 448
    move v7, v0

    .line 452
    .local v7, "quickOk":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 453
    .local v3, "configUrl":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v8, Lokhttp3/Request$Builder;

    invoke-direct {v8}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v8, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v8

    invoke-virtual {v8}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v8

    invoke-virtual {v0, v8}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;

    :try_start_5
    move-object v0, v8

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v9, 0x0

    .line 454
    .local v9, "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-nez v10, :cond_3

    .line 455
    if-eqz v7, :cond_2

    .end local v0    # "resp":Lokhttp3/Response;
    .end local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    :cond_2
    :try_start_6
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "HTTP "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "actionParam":Ljava/lang/String;
    .end local v3    # "configUrl":Ljava/lang/String;
    .end local v4    # "quickUrl":Ljava/lang/String;
    .end local v7    # "quickOk":Z
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 453
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    .restart local v2    # "actionParam":Ljava/lang/String;
    .restart local v3    # "configUrl":Ljava/lang/String;
    .restart local v4    # "quickUrl":Ljava/lang/String;
    .restart local v7    # "quickOk":Z
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :catchall_3
    move-exception v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object v2, v0

    goto/16 :goto_d

    .line 457
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    :cond_3
    :try_start_7
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-eqz v10, :cond_4

    :try_start_8
    invoke-virtual {v10}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v10

    goto :goto_2

    :cond_4
    move-object v10, v5

    :goto_2
    if-nez v10, :cond_5

    const-string v10, ""
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 453
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v9    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$html$1":I
    :cond_5
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v8, v10

    .line 460
    .local v8, "html":Ljava/lang/String;
    invoke-static {v8}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v9

    .line 461
    .local v9, "doc":Lorg/jsoup/nodes/Document;
    const-string v0, "form"

    invoke-virtual {v9, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v10, "select(...)"

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1124
    .local v11, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lorg/jsoup/nodes/Element;

    .local v14, "it":Lorg/jsoup/nodes/Element;
    const/4 v15, 0x0

    .line 461
    .local v15, "$i$a$-firstOrNull-CccamAndOscamService$setSingleReaderEnabled$form$1":I
    const-string v6, "input[name=user]"

    invoke-virtual {v14, v6}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    .line 1124
    .end local v14    # "it":Lorg/jsoup/nodes/Element;
    .end local v15    # "$i$a$-firstOrNull-CccamAndOscamService$setSingleReaderEnabled$form$1":I
    if-nez v6, :cond_6

    goto :goto_4

    :cond_6
    const/4 v6, 0x0

    goto :goto_3

    .line 1125
    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_7
    move-object v13, v5

    .line 461
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$firstOrNull":I
    :goto_4
    check-cast v13, Lorg/jsoup/nodes/Element;

    if-nez v13, :cond_9

    .line 462
    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v0, "$this$setSingleReaderEnabled_u24lambda_u2426":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v5, 0x0

    .line 463
    .local v5, "$i$a$-run-CccamAndOscamService$setSingleReaderEnabled$form$2":I
    if-eqz v7, :cond_8

    return-void

    :cond_8
    new-instance v6, Ljava/lang/IllegalStateException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u0641\u0631\u0645 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u06cc\u0627\u0641\u062a \u0646\u0634\u062f"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 461
    .end local v0    # "$this$setSingleReaderEnabled_u24lambda_u2426":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v5    # "$i$a$-run-CccamAndOscamService$setSingleReaderEnabled$form$2":I
    :cond_9
    move-object v6, v13

    .line 466
    .local v6, "form":Lorg/jsoup/nodes/Element;
    new-instance v0, Lokhttp3/FormBody$Builder;

    const/4 v11, 0x1

    invoke-direct {v0, v5, v11, v5}, Lokhttp3/FormBody$Builder;-><init>(Ljava/nio/charset/Charset;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v12, v0

    .line 467
    .local v12, "formBuilder":Lokhttp3/FormBody$Builder;
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v13, v0

    check-cast v13, Ljava/util/Set;

    .line 468
    .local v13, "added":Ljava/util/Set;
    const-string v0, "input[name]"

    invoke-virtual {v6, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const-string v15, "0"

    const-string v5, "name"

    const-string v11, "Save"

    const-string v16, "1"

    move-object/from16 v17, v2

    .end local v2    # "actionParam":Ljava/lang/String;
    .local v17, "actionParam":Ljava/lang/String;
    const-string v2, "enable"

    move-object/from16 v18, v3

    .end local v3    # "configUrl":Ljava/lang/String;
    .local v18, "configUrl":Ljava/lang/String;
    const-string v3, "action"

    move-object/from16 v19, v4

    .end local v4    # "quickUrl":Ljava/lang/String;
    .local v19, "quickUrl":Ljava/lang/String;
    const-string v4, "attr(...)"

    move-object/from16 v20, v8

    .end local v8    # "html":Ljava/lang/String;
    .local v20, "html":Ljava/lang/String;
    const-string v8, "value"

    if-eqz v14, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 469
    .local v14, "input":Lorg/jsoup/nodes/Element;
    invoke-virtual {v14, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 470
    .local v5, "name":Ljava/lang/String;
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v21, v5

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v21

    if-nez v21, :cond_18

    invoke-interface {v13, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_a

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto :goto_5

    .line 471
    :cond_a
    move-object/from16 v21, v0

    const-string v0, "type"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v22, v9

    .end local v9    # "doc":Lorg/jsoup/nodes/Document;
    .local v22, "doc":Lorg/jsoup/nodes/Document;
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "toLowerCase(...)"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 472
    .local v0, "type":Ljava/lang/String;
    nop

    .line 473
    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 474
    if-eqz p2, :cond_b

    move-object/from16 v15, v16

    :cond_b
    invoke-virtual {v12, v5, v15}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 475
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto :goto_5

    .line 477
    :cond_c
    const-string v2, "checkbox"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v9, "ifEmpty(...)"

    const-string v15, "checked"

    if-eqz v2, :cond_10

    invoke-virtual {v14, v15}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 478
    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_d

    const/4 v3, 0x1

    goto :goto_6

    :cond_d
    const/4 v3, 0x0

    :goto_6
    if-eqz v3, :cond_e

    .line 1107
    const/4 v2, 0x0

    .line 478
    .local v2, "$i$a$-ifEmpty-CccamAndOscamService$setSingleReaderEnabled$1":I
    move-object/from16 v2, v16

    .end local v2    # "$i$a$-ifEmpty-CccamAndOscamService$setSingleReaderEnabled$1":I
    :cond_e
    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v12, v5, v2}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 479
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    .line 477
    :cond_f
    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    .line 481
    :cond_10
    const-string v2, "radio"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v14, v15}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 482
    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5, v2}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 483
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    .line 481
    :cond_11
    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    .line 485
    :cond_12
    const-string v2, "submit"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v15, 0x1

    invoke-static {v2, v11, v15}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_7

    :cond_13
    move v11, v15

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    goto/16 :goto_5

    .line 486
    :cond_14
    :goto_7
    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_15

    move v3, v15

    goto :goto_8

    :cond_15
    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_16

    .line 1107
    const/4 v2, 0x0

    .line 486
    .local v2, "$i$a$-ifEmpty-CccamAndOscamService$setSingleReaderEnabled$2":I
    nop

    .end local v2    # "$i$a$-ifEmpty-CccamAndOscamService$setSingleReaderEnabled$2":I
    goto :goto_9

    :cond_16
    move-object v11, v2

    :goto_9
    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v12, v5, v11}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 487
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v11, v15

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    goto/16 :goto_5

    .line 490
    :cond_17
    const/4 v15, 0x1

    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5, v2}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 491
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v11, v15

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v0, v21

    move-object/from16 v9, v22

    const/4 v5, 0x0

    goto/16 :goto_5

    .line 470
    .end local v0    # "type":Ljava/lang/String;
    .end local v22    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v9    # "doc":Lorg/jsoup/nodes/Document;
    :cond_18
    move-object/from16 v21, v0

    move-object/from16 v22, v9

    const/4 v15, 0x1

    .end local v9    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v22    # "doc":Lorg/jsoup/nodes/Document;
    move v11, v15

    move-object/from16 v2, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    const/4 v5, 0x0

    goto/16 :goto_5

    .line 495
    .end local v5    # "name":Ljava/lang/String;
    .end local v14    # "input":Lorg/jsoup/nodes/Element;
    .end local v22    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v9    # "doc":Lorg/jsoup/nodes/Document;
    :cond_19
    move-object/from16 v22, v9

    .end local v9    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v22    # "doc":Lorg/jsoup/nodes/Document;
    invoke-interface {v13, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 496
    if-eqz p2, :cond_1a

    move-object/from16 v15, v16

    :cond_1a
    invoke-virtual {v12, v2, v15}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 498
    :cond_1b
    const-string v0, "select[name]"

    invoke-virtual {v6, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 499
    .local v2, "select":Lorg/jsoup/nodes/Element;
    invoke-virtual {v2, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 500
    .local v9, "name":Ljava/lang/String;
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1c

    invoke-interface {v13, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1d

    goto :goto_a

    .line 501
    :cond_1d
    const-string v14, "option[selected]"

    invoke-virtual {v2, v14}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v14

    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/util/List;

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    if-nez v14, :cond_1e

    const-string v14, "option"

    invoke-virtual {v2, v14}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v14

    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/util/List;

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 502
    .local v14, "opt":Lorg/jsoup/nodes/Element;
    :cond_1e
    if-eqz v14, :cond_1c

    .line 503
    invoke-virtual {v14, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v9, v15}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 504
    invoke-interface {v13, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 507
    .end local v2    # "select":Lorg/jsoup/nodes/Element;
    .end local v9    # "name":Ljava/lang/String;
    .end local v14    # "opt":Lorg/jsoup/nodes/Element;
    :cond_1f
    invoke-interface {v13, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {v12, v3, v11}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 508
    :cond_20
    invoke-virtual {v6, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 1107
    const/4 v0, 0x0

    .line 508
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$setSingleReaderEnabled$postUrl$1":I
    nop

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$setSingleReaderEnabled$postUrl$1":I
    const-string v0, "readerconfig.html"

    :cond_21
    check-cast v0, Ljava/lang/String;

    .local v0, "a":Ljava/lang/String;
    const/4 v2, 0x0

    .line 509
    .local v2, "$i$a$-let-CccamAndOscamService$setSingleReaderEnabled$postUrl$2":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "http"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v3, v5, v4, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    goto :goto_b

    :cond_22
    const-string v3, "/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "http://192.168.137.4:8888/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .line 508
    .end local v0    # "a":Ljava/lang/String;
    .end local v2    # "$i$a$-let-CccamAndOscamService$setSingleReaderEnabled$postUrl$2":I
    :goto_b
    move-object v2, v0

    .line 511
    .local v2, "postUrl":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v12}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v4

    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v3, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    invoke-virtual {v0, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    :try_start_9
    move-object v0, v3

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v4, 0x0

    .line 512
    .local v4, "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$3":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v5

    if-nez v5, :cond_24

    if-eqz v7, :cond_23

    goto :goto_c

    .line 513
    :cond_23
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u062e\u0637\u0627 \u062f\u0631 \u0630\u062e\u06cc\u0631\u0647 \u0648\u0636\u0639\u06cc\u062a "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ": "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "postUrl":Ljava/lang/String;
    .end local v6    # "form":Lorg/jsoup/nodes/Element;
    .end local v7    # "quickOk":Z
    .end local v12    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "added":Ljava/util/Set;
    .end local v17    # "actionParam":Ljava/lang/String;
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "quickUrl":Ljava/lang/String;
    .end local v20    # "html":Ljava/lang/String;
    .end local v22    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    throw v5

    .line 515
    .restart local v2    # "postUrl":Ljava/lang/String;
    .restart local v6    # "form":Lorg/jsoup/nodes/Element;
    .restart local v7    # "quickOk":Z
    .restart local v12    # "formBuilder":Lokhttp3/FormBody$Builder;
    .restart local v13    # "added":Ljava/util/Set;
    .restart local v17    # "actionParam":Ljava/lang/String;
    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local v19    # "quickUrl":Ljava/lang/String;
    .restart local v20    # "html":Ljava/lang/String;
    .restart local v22    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :cond_24
    :goto_c
    nop

    .end local v0    # "resp":Lokhttp3/Response;
    .end local v4    # "$i$a$-use-CccamAndOscamService$setSingleReaderEnabled$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 511
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 516
    return-void

    .line 511
    :catchall_4
    move-exception v0

    move-object v4, v0

    .end local v2    # "postUrl":Ljava/lang/String;
    .end local v6    # "form":Lorg/jsoup/nodes/Element;
    .end local v7    # "quickOk":Z
    .end local v12    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "added":Ljava/util/Set;
    .end local v17    # "actionParam":Ljava/lang/String;
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "quickUrl":Ljava/lang/String;
    .end local v20    # "html":Ljava/lang/String;
    .end local v22    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    :try_start_a
    throw v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .restart local v2    # "postUrl":Ljava/lang/String;
    .restart local v6    # "form":Lorg/jsoup/nodes/Element;
    .restart local v7    # "quickOk":Z
    .restart local v12    # "formBuilder":Lokhttp3/FormBody$Builder;
    .restart local v13    # "added":Ljava/util/Set;
    .restart local v17    # "actionParam":Ljava/lang/String;
    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local v19    # "quickUrl":Ljava/lang/String;
    .restart local v20    # "html":Ljava/lang/String;
    .restart local v22    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :catchall_5
    move-exception v0

    move-object v5, v0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5

    .line 453
    .end local v6    # "form":Lorg/jsoup/nodes/Element;
    .end local v12    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "added":Ljava/util/Set;
    .end local v17    # "actionParam":Ljava/lang/String;
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "quickUrl":Ljava/lang/String;
    .end local v20    # "html":Ljava/lang/String;
    .end local v22    # "doc":Lorg/jsoup/nodes/Document;
    .local v2, "actionParam":Ljava/lang/String;
    .restart local v3    # "configUrl":Ljava/lang/String;
    .local v4, "quickUrl":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object v2, v0

    .end local v2    # "actionParam":Ljava/lang/String;
    .end local v3    # "configUrl":Ljava/lang/String;
    .end local v4    # "quickUrl":Ljava/lang/String;
    .end local v7    # "quickOk":Z
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "enable":Z
    :goto_d
    :try_start_b
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .restart local v7    # "quickOk":Z
    .restart local v17    # "actionParam":Ljava/lang/String;
    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local v19    # "quickUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "enable":Z
    :catchall_7
    move-exception v0

    move-object v3, v0

    invoke-static {v8, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private final updateOscamReaderFields(Ljava/lang/String;Lcom/example/cccamautoupdater/OscamLineData;)V
    .locals 34
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "data"    # Lcom/example/cccamautoupdater/OscamLineData;

    .line 998
    move-object/from16 v1, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://192.168.137.4:8888/readerconfig.html?label="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 999
    .local v3, "configUrl":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    invoke-virtual {v0, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v4

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v5, 0x0

    .line 1000
    .local v5, "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    const-string v7, ": "

    if-eqz v6, :cond_33

    .line 1003
    :try_start_1
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const/4 v8, 0x0

    if-eqz v6, :cond_0

    :try_start_2
    invoke-virtual {v6}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 999
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    :catchall_0
    move-exception v0

    move-object v6, v1

    move-object/from16 v17, v3

    move-object v1, v0

    goto/16 :goto_14

    .line 1003
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v5    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    :cond_0
    move-object v6, v8

    :goto_0
    const-string v9, ""

    if-nez v6, :cond_1

    move-object v6, v9

    .line 999
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    :cond_1
    invoke-static {v4, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v4, v6

    .line 1005
    .local v4, "html":Ljava/lang/String;
    invoke-static {v4}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v5

    .line 1006
    .local v5, "doc":Lorg/jsoup/nodes/Document;
    const-string v0, "form"

    invoke-virtual {v5, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v6, "select(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1150
    .local v10, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lorg/jsoup/nodes/Element;

    .local v13, "it":Lorg/jsoup/nodes/Element;
    const/4 v14, 0x0

    .line 1006
    .local v14, "$i$a$-firstOrNull-CccamAndOscamService$updateOscamReaderFields$form$1":I
    const-string v15, "input[name=user]"

    invoke-virtual {v13, v15}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v15

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    .line 1150
    .end local v13    # "it":Lorg/jsoup/nodes/Element;
    .end local v14    # "$i$a$-firstOrNull-CccamAndOscamService$updateOscamReaderFields$form$1":I
    if-nez v15, :cond_2

    goto :goto_1

    .line 1151
    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_3
    move-object v12, v8

    .line 1006
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v12, Lorg/jsoup/nodes/Element;

    const-string v0, " \u067e\u06cc\u062f\u0627 \u0646\u0634\u062f"

    if-eqz v12, :cond_32

    move-object v10, v12

    .line 1008
    .local v10, "form":Lorg/jsoup/nodes/Element;
    new-instance v11, Lokhttp3/FormBody$Builder;

    const/4 v12, 0x1

    invoke-direct {v11, v8, v12, v8}, Lokhttp3/FormBody$Builder;-><init>(Ljava/nio/charset/Charset;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1009
    .local v11, "formBuilder":Lokhttp3/FormBody$Builder;
    new-instance v13, Ljava/util/LinkedHashSet;

    invoke-direct {v13}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v13, Ljava/util/Set;

    .line 1010
    .local v13, "addedNames":Ljava/util/Set;
    const/4 v14, 0x0

    .line 1012
    .local v14, "foundUser":Z
    const-string v15, "input[name]"

    invoke-virtual {v10, v15}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v15

    invoke-virtual {v15}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-string v8, "name"

    const-string v12, "Save"

    move-object/from16 v17, v3

    .end local v3    # "configUrl":Ljava/lang/String;
    .local v17, "configUrl":Ljava/lang/String;
    const-string v3, "1"

    move-object/from16 v18, v4

    .end local v4    # "html":Ljava/lang/String;
    .local v18, "html":Ljava/lang/String;
    const-string v4, "action"

    move-object/from16 v19, v5

    .end local v5    # "doc":Lorg/jsoup/nodes/Document;
    .local v19, "doc":Lorg/jsoup/nodes/Document;
    const-string v5, "enable"

    move-object/from16 v20, v9

    const-string v9, "attr(...)"

    move-object/from16 v21, v0

    const-string v0, "value"

    if-eqz v16, :cond_1c

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v23, v15

    move-object/from16 v15, v16

    check-cast v15, Lorg/jsoup/nodes/Element;

    .line 1013
    .local v15, "input":Lorg/jsoup/nodes/Element;
    invoke-virtual {v15, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1014
    .local v8, "name":Ljava/lang/String;
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v16, v8

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_1a

    invoke-interface {v13, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_4

    move-object/from16 v24, v2

    move-object/from16 v16, v7

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1015
    :cond_4
    move-object/from16 v16, v7

    const-string v7, "type"

    invoke-virtual {v15, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v7, "toLowerCase(...)"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1016
    .local v1, "type":Ljava/lang/String;
    nop

    .line 1017
    const-string v7, "user"

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 1018
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_6

    move-object/from16 v0, v20

    :cond_6
    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1019
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1020
    const/4 v14, 0x1

    move-object/from16 v1, p1

    move-object/from16 v7, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v9, v20

    move-object/from16 v0, v21

    move-object/from16 v15, v23

    const/4 v8, 0x0

    const/4 v12, 0x1

    goto/16 :goto_2

    .line 1022
    :cond_7
    const-string v7, "password"

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getPassword()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_8

    .line 1023
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getPassword()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1024
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v24, v2

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1026
    :cond_8
    const-string v7, "device"

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getDevice()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 1027
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getDevice()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1028
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v24, v2

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1030
    :cond_9
    const-string v7, "group"

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    move-object/from16 v24, v2

    const-string v2, "ifBlank(...)"

    if-eqz v7, :cond_b

    .line 1031
    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1107
    const/4 v0, 0x0

    .line 1031
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getGroup()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$1":I
    :cond_a
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1032
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1034
    :cond_b
    const-string v7, "cccmaxhops"

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    .line 1035
    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 1107
    const/4 v0, 0x0

    .line 1035
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$2":I
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccMaxHops()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$2":I
    :cond_c
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1036
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1038
    :cond_d
    const-string v2, "ccckeepalive"

    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    const/4 v7, 0x1

    goto/16 :goto_8

    .line 1042
    :cond_e
    const-string v2, "checkbox"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "ifEmpty(...)"

    const-string v7, "checked"

    if-eqz v2, :cond_12

    invoke-virtual {v15, v7}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    .line 1043
    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_f

    const/16 v22, 0x1

    goto :goto_4

    :cond_f
    const/16 v22, 0x0

    :goto_4
    if-eqz v22, :cond_10

    .line 1107
    const/4 v0, 0x0

    .line 1043
    .local v0, "$i$a$-ifEmpty-CccamAndOscamService$updateOscamReaderFields$3":I
    nop

    .end local v0    # "$i$a$-ifEmpty-CccamAndOscamService$updateOscamReaderFields$3":I
    goto :goto_5

    :cond_10
    move-object v3, v0

    :goto_5
    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v11, v8, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1044
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1042
    :cond_11
    const/4 v7, 0x1

    goto/16 :goto_9

    .line 1046
    :cond_12
    const-string v2, "radio"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-virtual {v15, v7}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1047
    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1048
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    goto :goto_9

    .line 1046
    :cond_13
    const/4 v7, 0x1

    goto :goto_9

    .line 1050
    :cond_14
    const-string v2, "submit"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x1

    invoke-static {v2, v12, v7}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_15

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 1051
    :cond_15
    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_16

    move/from16 v22, v7

    goto :goto_6

    :cond_16
    const/16 v22, 0x0

    :goto_6
    if-eqz v22, :cond_17

    .line 1107
    const/4 v0, 0x0

    .line 1051
    .local v0, "$i$a$-ifEmpty-CccamAndOscamService$updateOscamReaderFields$4":I
    nop

    .end local v0    # "$i$a$-ifEmpty-CccamAndOscamService$updateOscamReaderFields$4":I
    goto :goto_7

    :cond_17
    move-object v12, v0

    :goto_7
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v8, v12}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1052
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 1055
    :cond_18
    const/4 v7, 0x1

    invoke-virtual {v15, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v8, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1056
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 1038
    :cond_19
    const/4 v7, 0x1

    .line 1039
    :goto_8
    invoke-virtual {v11, v8, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1040
    invoke-interface {v13, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 1014
    .end local v1    # "type":Ljava/lang/String;
    :cond_1a
    move-object/from16 v24, v2

    move-object/from16 v16, v7

    const/4 v7, 0x1

    .line 1012
    .end local v8    # "name":Ljava/lang/String;
    .end local v15    # "input":Lorg/jsoup/nodes/Element;
    :cond_1b
    :goto_9
    move-object/from16 v1, p1

    move v12, v7

    move-object/from16 v7, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v9, v20

    move-object/from16 v0, v21

    move-object/from16 v15, v23

    move-object/from16 v2, v24

    const/4 v8, 0x0

    goto/16 :goto_2

    .line 1060
    :cond_1c
    move-object/from16 v24, v2

    move-object/from16 v16, v7

    const/4 v7, 0x1

    invoke-interface {v13, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    .line 1061
    invoke-virtual {v11, v5, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1062
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1064
    :cond_1d
    const-string v1, "select[name]"

    invoke-virtual {v10, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 1065
    .local v2, "select":Lorg/jsoup/nodes/Element;
    invoke-virtual {v2, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1066
    .local v5, "name":Ljava/lang/String;
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v15, v5

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_28

    invoke-interface {v13, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1e

    goto :goto_a

    .line 1067
    :cond_1e
    const-string v15, "cccversion"

    invoke-static {v5, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    const-string v7, "option[selected]"

    const-string v3, "option"

    if-eqz v15, :cond_25

    .line 1068
    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v15

    invoke-static {v15, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 1152
    .local v23, "$i$f$firstOrNull":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v25

    :goto_b
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v26

    if-eqz v26, :cond_22

    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v27, v1

    .local v26, "element$iv":Ljava/lang/Object;
    move-object/from16 v1, v26

    check-cast v1, Lorg/jsoup/nodes/Element;

    .local v1, "it":Lorg/jsoup/nodes/Element;
    const/16 v28, 0x0

    .line 1069
    .local v28, "$i$a$-firstOrNull-CccamAndOscamService$updateOscamReaderFields$targetOpt$1":I
    move-object/from16 v29, v8

    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccVersion()Ljava/lang/String;

    move-result-object v30

    move-object/from16 v31, v15

    .end local v15    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v31, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    move-object/from16 v15, v30

    check-cast v15, Ljava/lang/CharSequence;

    move-object/from16 v33, v4

    move-object/from16 v30, v10

    move-object/from16 v32, v12

    const/4 v4, 0x0

    const/4 v10, 0x2

    const/4 v12, 0x0

    .end local v10    # "form":Lorg/jsoup/nodes/Element;
    .local v30, "form":Lorg/jsoup/nodes/Element;
    invoke-static {v8, v15, v12, v10, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_20

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v15, "text(...)"

    invoke-static {v8, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getCccVersion()Ljava/lang/String;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v8, v15, v12, v10, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1f

    goto :goto_c

    :cond_1f
    const/4 v12, 0x0

    goto :goto_d

    :cond_20
    :goto_c
    const/4 v12, 0x1

    .line 1152
    .end local v1    # "it":Lorg/jsoup/nodes/Element;
    .end local v28    # "$i$a$-firstOrNull-CccamAndOscamService$updateOscamReaderFields$targetOpt$1":I
    :goto_d
    if-eqz v12, :cond_21

    goto :goto_e

    :cond_21
    move-object/from16 v1, v27

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v15, v31

    move-object/from16 v12, v32

    move-object/from16 v4, v33

    goto :goto_b

    .line 1153
    .end local v26    # "element$iv":Ljava/lang/Object;
    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .end local v31    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v10    # "form":Lorg/jsoup/nodes/Element;
    .restart local v15    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_22
    move-object/from16 v27, v1

    move-object/from16 v33, v4

    move-object/from16 v29, v8

    move-object/from16 v30, v10

    move-object/from16 v32, v12

    move-object/from16 v31, v15

    .end local v10    # "form":Lorg/jsoup/nodes/Element;
    .end local v15    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v30    # "form":Lorg/jsoup/nodes/Element;
    .restart local v31    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 1068
    .end local v23    # "$i$f$firstOrNull":I
    .end local v31    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_e
    check-cast v26, Lorg/jsoup/nodes/Element;

    if-nez v26, :cond_23

    .line 1070
    invoke-virtual {v2, v7}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v26, v1

    check-cast v26, Lorg/jsoup/nodes/Element;

    .line 1068
    if-nez v26, :cond_23

    .line 1070
    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v26, v1

    check-cast v26, Lorg/jsoup/nodes/Element;

    .line 1068
    :cond_23
    move-object/from16 v1, v26

    .line 1071
    .local v1, "targetOpt":Lorg/jsoup/nodes/Element;
    if-eqz v1, :cond_24

    .line 1072
    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v5, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1073
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v27

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v12, v32

    move-object/from16 v4, v33

    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1071
    :cond_24
    move-object/from16 v1, v27

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v12, v32

    move-object/from16 v4, v33

    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1076
    .end local v1    # "targetOpt":Lorg/jsoup/nodes/Element;
    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .restart local v10    # "form":Lorg/jsoup/nodes/Element;
    :cond_25
    move-object/from16 v27, v1

    move-object/from16 v33, v4

    move-object/from16 v29, v8

    move-object/from16 v30, v10

    move-object/from16 v32, v12

    .end local v10    # "form":Lorg/jsoup/nodes/Element;
    .restart local v30    # "form":Lorg/jsoup/nodes/Element;
    invoke-virtual {v2, v7}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    if-nez v1, :cond_26

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 1077
    .local v1, "opt":Lorg/jsoup/nodes/Element;
    :cond_26
    if-eqz v1, :cond_27

    .line 1078
    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v5, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1079
    invoke-interface {v13, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v27

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v12, v32

    move-object/from16 v4, v33

    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1077
    :cond_27
    move-object/from16 v1, v27

    move-object/from16 v8, v29

    move-object/from16 v10, v30

    move-object/from16 v12, v32

    move-object/from16 v4, v33

    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1066
    .end local v1    # "opt":Lorg/jsoup/nodes/Element;
    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .restart local v10    # "form":Lorg/jsoup/nodes/Element;
    :cond_28
    move-object/from16 v27, v1

    move-object/from16 v33, v4

    move-object/from16 v29, v8

    move-object/from16 v30, v10

    move-object/from16 v32, v12

    .end local v10    # "form":Lorg/jsoup/nodes/Element;
    .restart local v30    # "form":Lorg/jsoup/nodes/Element;
    const/4 v7, 0x1

    goto/16 :goto_a

    .line 1083
    .end local v2    # "select":Lorg/jsoup/nodes/Element;
    .end local v5    # "name":Ljava/lang/String;
    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .restart local v10    # "form":Lorg/jsoup/nodes/Element;
    :cond_29
    move-object/from16 v33, v4

    move-object/from16 v30, v10

    move-object/from16 v32, v12

    .end local v10    # "form":Lorg/jsoup/nodes/Element;
    .restart local v30    # "form":Lorg/jsoup/nodes/Element;
    if-eqz v14, :cond_31

    .line 1084
    move-object/from16 v0, v33

    invoke-interface {v13, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    move-object/from16 v1, v32

    invoke-virtual {v11, v0, v1}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 1085
    :cond_2a
    move-object/from16 v1, v30

    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .local v1, "form":Lorg/jsoup/nodes/Element;
    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 1107
    const/4 v0, 0x0

    .line 1085
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$postUrl$1":I
    nop

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$updateOscamReaderFields$postUrl$1":I
    const-string v0, "readerconfig.html"

    :cond_2b
    check-cast v0, Ljava/lang/String;

    .local v0, "a":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1086
    .local v2, "$i$a$-let-CccamAndOscamService$updateOscamReaderFields$postUrl$2":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "http"

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v0, v3, v5, v4, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_f

    :cond_2c
    const-string v3, "/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://192.168.137.4:8888/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .line 1085
    .end local v0    # "a":Ljava/lang/String;
    .end local v2    # "$i$a$-let-CccamAndOscamService$updateOscamReaderFields$postUrl$2":I
    :goto_f
    move-object v2, v0

    .line 1088
    .local v2, "postUrl":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v11}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v4

    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v3, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    invoke-virtual {v0, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    :try_start_3
    move-object v0, v3

    check-cast v0, Lokhttp3/Response;

    .local v0, "postResp":Lokhttp3/Response;
    const/4 v4, 0x0

    .line 1089
    .local v4, "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$5":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v6

    if-eqz v6, :cond_30

    .line 1092
    nop

    .end local v0    # "postResp":Lokhttp3/Response;
    .end local v4    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1088
    const/4 v0, 0x0

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 1094
    invoke-virtual/range {p2 .. p2}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2e

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_10

    :cond_2d
    move v12, v5

    goto :goto_11

    :cond_2e
    :goto_10
    const/4 v12, 0x1

    :goto_11
    if-nez v12, :cond_2f

    .line 1095
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, v24

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v6, p1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "&action=Enable"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1096
    .local v3, "enableUrl":Ljava/lang/String;
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v0, "$this$updateOscamReaderFields_u24lambda_u2463":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v4, 0x0

    .line 1097
    .local v4, "$i$a$-runCatching-CccamAndOscamService$updateOscamReaderFields$6":I
    invoke-direct {v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v5

    new-instance v7, Lokhttp3/Request$Builder;

    invoke-direct {v7}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v7, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v7

    invoke-virtual {v7}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v7

    invoke-virtual {v5, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v5

    invoke-interface {v5}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Response;->close()V

    .line 1098
    nop

    .end local v0    # "$this$updateOscamReaderFields_u24lambda_u2463":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v4    # "$i$a$-runCatching-CccamAndOscamService$updateOscamReaderFields$6":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1096
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_12

    :catchall_1
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 1094
    .end local v3    # "enableUrl":Ljava/lang/String;
    :cond_2f
    move-object/from16 v6, p1

    .line 1100
    :goto_12
    return-void

    .line 1090
    .local v0, "postResp":Lokhttp3/Response;
    .local v4, "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$5":I
    :cond_30
    move-object/from16 v6, p1

    :try_start_5
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u062e\u0637\u0627 \u062f\u0631 \u0630\u062e\u06cc\u0631\u0647 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v9, v16

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "form":Lorg/jsoup/nodes/Element;
    .end local v2    # "postUrl":Ljava/lang/String;
    .end local v11    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "addedNames":Ljava/util/Set;
    .end local v14    # "foundUser":Z
    .end local v17    # "configUrl":Ljava/lang/String;
    .end local v18    # "html":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1088
    .end local v0    # "postResp":Lokhttp3/Response;
    .end local v4    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$5":I
    .restart local v1    # "form":Lorg/jsoup/nodes/Element;
    .restart local v2    # "postUrl":Ljava/lang/String;
    .restart local v11    # "formBuilder":Lokhttp3/FormBody$Builder;
    .restart local v13    # "addedNames":Ljava/util/Set;
    .restart local v14    # "foundUser":Z
    .restart local v17    # "configUrl":Ljava/lang/String;
    .restart local v18    # "html":Ljava/lang/String;
    .restart local v19    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :catchall_2
    move-exception v0

    goto :goto_13

    :catchall_3
    move-exception v0

    move-object/from16 v6, p1

    :goto_13
    move-object v4, v0

    .end local v1    # "form":Lorg/jsoup/nodes/Element;
    .end local v2    # "postUrl":Ljava/lang/String;
    .end local v11    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "addedNames":Ljava/util/Set;
    .end local v14    # "foundUser":Z
    .end local v17    # "configUrl":Ljava/lang/String;
    .end local v18    # "html":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :try_start_6
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .restart local v1    # "form":Lorg/jsoup/nodes/Element;
    .restart local v2    # "postUrl":Ljava/lang/String;
    .restart local v11    # "formBuilder":Lokhttp3/FormBody$Builder;
    .restart local v13    # "addedNames":Ljava/util/Set;
    .restart local v14    # "foundUser":Z
    .restart local v17    # "configUrl":Ljava/lang/String;
    .restart local v18    # "html":Ljava/lang/String;
    .restart local v19    # "doc":Lorg/jsoup/nodes/Document;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :catchall_4
    move-exception v0

    move-object v5, v0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5

    .line 1083
    .end local v1    # "form":Lorg/jsoup/nodes/Element;
    .end local v2    # "postUrl":Ljava/lang/String;
    .restart local v30    # "form":Lorg/jsoup/nodes/Element;
    :cond_31
    move-object/from16 v6, p1

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0641\u06cc\u0644\u062f user \u062f\u0631 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v3, v21

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1007
    .end local v11    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v13    # "addedNames":Ljava/util/Set;
    .end local v14    # "foundUser":Z
    .end local v17    # "configUrl":Ljava/lang/String;
    .end local v18    # "html":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .end local v30    # "form":Lorg/jsoup/nodes/Element;
    .local v3, "configUrl":Ljava/lang/String;
    .local v4, "html":Ljava/lang/String;
    .local v5, "doc":Lorg/jsoup/nodes/Document;
    :cond_32
    move-object v6, v1

    move-object/from16 v17, v3

    move-object v3, v0

    .end local v3    # "configUrl":Ljava/lang/String;
    .restart local v17    # "configUrl":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0641\u0631\u0645 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1001
    .end local v4    # "html":Ljava/lang/String;
    .end local v17    # "configUrl":Ljava/lang/String;
    .local v0, "resp":Lokhttp3/Response;
    .restart local v3    # "configUrl":Ljava/lang/String;
    .local v5, "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    :cond_33
    move-object v6, v1

    move-object/from16 v17, v3

    move-object v9, v7

    .end local v3    # "configUrl":Ljava/lang/String;
    .restart local v17    # "configUrl":Ljava/lang/String;
    :try_start_7
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u062e\u0637\u0627 \u062f\u0631 \u062e\u0648\u0627\u0646\u062f\u0646 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v17    # "configUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 999
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$updateOscamReaderFields$html$1":I
    .restart local v17    # "configUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :catchall_5
    move-exception v0

    move-object v1, v0

    goto :goto_14

    .end local v17    # "configUrl":Ljava/lang/String;
    .restart local v3    # "configUrl":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object v6, v1

    move-object/from16 v17, v3

    move-object v1, v0

    .end local v3    # "configUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :goto_14
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .restart local v17    # "configUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    .restart local p2    # "data":Lcom/example/cccamautoupdater/OscamLineData;
    :catchall_7
    move-exception v0

    move-object v2, v0

    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method public final addServerAndReader-BWLJW6A(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p4, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->label:I

    sub-int/2addr p4, v2

    iput p4, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;

    invoke-direct {v0, p0, p4}, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p4, v0

    .local p4, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p4, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 518
    iget v2, p4, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p4    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p4    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, p0

    .local v6, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    move-object v4, p2

    .local v4, "customLabelInput":Ljava/lang/String;
    move-object v3, p1

    .local v3, "urlInput":Ljava/lang/String;
    move-object v5, p3

    .line 519
    .local v5, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance p2, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$2;

    const/4 v7, 0x0

    move-object v2, p2

    invoke-direct/range {v2 .. v7}, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    check-cast p2, Lkotlin/jvm/functions/Function2;

    const/4 p3, 0x1

    iput p3, p4, Lcom/example/cccamautoupdater/CccamAndOscamService$addServerAndReader$1;->label:I

    invoke-static {p1, p2, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v3    # "urlInput":Ljava/lang/String;
    .end local v4    # "customLabelInput":Ljava/lang/String;
    .end local v5    # "onLog":Lkotlin/jvm/functions/Function1;
    .end local v6    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    if-ne p1, v1, :cond_1

    .line 518
    return-object v1

    .line 519
    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 549
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final appendTimedLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 29
    .param p1, "msg"    # Ljava/lang/String;

    move-object/from16 v1, p1

    const-string v0, "msg"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->nowTimeStr()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 138
    .local v2, "line":Ljava/lang/String;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 139
    .local v3, "now":J
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v5, "[]"

    const-string v6, "timed_logs_json"

    invoke-interface {v0, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    move-object v5, v0

    .line 140
    .local v5, "raw":Ljava/lang/String;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v0, "$this$appendTimedLog_u24lambda_u243":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v7, 0x0

    .line 141
    .local v7, "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 142
    .local v8, "arr":Lorg/json/JSONArray;
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 143
    .local v9, "list":Ljava/util/List;
    const/4 v10, 0x0

    .local v10, "i":I
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const-string v12, "ts"

    if-ge v10, v11, :cond_3

    .line 144
    :try_start_1
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_1

    move/from16 v18, v7

    move-object/from16 v19, v8

    goto :goto_1

    :cond_1
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 145
    .local v13, "o":Lorg/json/JSONObject;
    invoke-virtual {v13, v12, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 146
    .local v14, "ts":J
    sub-long v16, v3, v14

    move/from16 v18, v7

    move-object/from16 v19, v8

    .end local v7    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .end local v8    # "arr":Lorg/json/JSONArray;
    .local v18, "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .local v19, "arr":Lorg/json/JSONArray;
    iget-wide v7, v0, Lcom/example/cccamautoupdater/CccamAndOscamService;->cache24HoursMs:J

    cmp-long v7, v16, v7

    if-gtz v7, :cond_2

    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    .end local v13    # "o":Lorg/json/JSONObject;
    .end local v14    # "ts":J
    :cond_2
    :goto_1
    add-int/lit8 v10, v10, 0x1

    move/from16 v7, v18

    move-object/from16 v8, v19

    goto :goto_0

    .end local v18    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .end local v19    # "arr":Lorg/json/JSONArray;
    .restart local v7    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .restart local v8    # "arr":Lorg/json/JSONArray;
    :cond_3
    move/from16 v18, v7

    move-object/from16 v19, v8

    .line 148
    .end local v7    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .end local v8    # "arr":Lorg/json/JSONArray;
    .end local v10    # "i":I
    .restart local v18    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .restart local v19    # "arr":Lorg/json/JSONArray;
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v7, v12, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "line"

    invoke-virtual {v7, v8, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "put(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 150
    .local v7, "outArr":Lorg/json/JSONArray;
    const/16 v8, 0x258

    invoke-static {v9, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1105
    .local v10, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lorg/json/JSONObject;

    .local v13, "it":Lorg/json/JSONObject;
    const/4 v14, 0x0

    .line 150
    .local v14, "$i$a$-forEach-CccamAndOscamService$appendTimedLog$kept$1$1":I
    invoke-virtual {v7, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1105
    nop

    .end local v12    # "element$iv":Ljava/lang/Object;
    .end local v13    # "it":Lorg/json/JSONObject;
    .end local v14    # "$i$a$-forEach-CccamAndOscamService$appendTimedLog$kept$1$1":I
    goto :goto_2

    .line 1106
    :cond_4
    nop

    .line 151
    .end local v8    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    invoke-direct {v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-virtual {v7}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v6, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 152
    move-object/from16 v20, v9

    check-cast v20, Ljava/lang/Iterable;

    const-string v6, "\n"

    move-object/from16 v21, v6

    check-cast v21, Ljava/lang/CharSequence;

    sget-object v6, Lcom/example/cccamautoupdater/CccamAndOscamService$appendTimedLog$kept$1$2;->INSTANCE:Lcom/example/cccamautoupdater/CccamAndOscamService$appendTimedLog$kept$1$2;

    move-object/from16 v26, v6

    check-cast v26, Lkotlin/jvm/functions/Function1;

    const/16 v27, 0x1e

    const/16 v28, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v20 .. v28}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 140
    .end local v0    # "$this$appendTimedLog_u24lambda_u243":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v7    # "outArr":Lorg/json/JSONArray;
    .end local v9    # "list":Ljava/util/List;
    .end local v18    # "$i$a$-runCatching-CccamAndOscamService$appendTimedLog$kept$1":I
    .end local v19    # "arr":Lorg/json/JSONArray;
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 153
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    move-object v0, v2

    :cond_5
    check-cast v0, Ljava/lang/String;

    .line 140
    nop

    .line 154
    .local v0, "kept":Ljava/lang/String;
    return-object v0
.end method

.method public final cachedSummary()Ljava/lang/String;
    .locals 18

    .line 243
    invoke-virtual/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getServers()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1111
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1119
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1120
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "element$iv$iv":Ljava/lang/Object;
    const/4 v10, 0x0

    .line 1119
    .local v10, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v11, v9

    check-cast v11, Lcom/example/cccamautoupdater/ServerSource;

    .local v11, "srv":Lcom/example/cccamautoupdater/ServerSource;
    const/4 v12, 0x0

    .line 244
    .local v12, "$i$a$-mapNotNull-CccamAndOscamService$cachedSummary$items$1":I
    invoke-virtual {v11}, Lcom/example/cccamautoupdater/ServerSource;->getId()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v14, p0

    invoke-virtual {v14, v13}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v13

    if-nez v13, :cond_0

    const/4 v13, 0x0

    move-object/from16 v17, v0

    move/from16 v16, v1

    goto :goto_1

    .line 245
    .local v13, "d":Lcom/example/cccamautoupdater/OscamLineData;
    :cond_0
    invoke-virtual {v11}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13}, Lcom/example/cccamautoupdater/OscamLineData;->getUser()Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_1

    invoke-virtual {v13}, Lcom/example/cccamautoupdater/OscamLineData;->getDevice()Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_1

    const-string v16, "OK"

    :cond_1
    move-object/from16 v17, v0

    move-object/from16 v0, v16

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v17, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    move/from16 v16, v1

    .end local v1    # "$i$f$mapNotNull":I
    .local v16, "$i$f$mapNotNull":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v15, ":"

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 1119
    .end local v11    # "srv":Lcom/example/cccamautoupdater/ServerSource;
    .end local v12    # "$i$a$-mapNotNull-CccamAndOscamService$cachedSummary$items$1":I
    .end local v13    # "d":Lcom/example/cccamautoupdater/OscamLineData;
    :goto_1
    if-eqz v13, :cond_2

    move-object v0, v13

    .line 1121
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1119
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1120
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v10    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    move/from16 v1, v16

    move-object/from16 v0, v17

    .end local v8    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 1122
    .end local v16    # "$i$f$mapNotNull":I
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$mapNotNull":I
    :cond_3
    move-object/from16 v14, p0

    move-object/from16 v17, v0

    move/from16 v16, v1

    .line 1123
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v16    # "$i$f$mapNotNull":I
    .restart local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1111
    nop

    .line 243
    .end local v16    # "$i$f$mapNotNull":I
    .end local v17    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 247
    .local v0, "items":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "empty"

    goto :goto_2

    :cond_4
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    const-string v1, " | "

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    return-object v1
.end method

.method public final continueUpdate-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;

    invoke-direct {v0, p0, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 299
    iget v2, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$2;

    const/4 v5, 0x0

    invoke-direct {v4, v2, p1, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$continueUpdate$1;->label:I

    invoke-static {v3, v4, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 303
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final fetchReadersStatusList-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "+",
            "Ljava/util/List<",
            "Lcom/example/cccamautoupdater/ReaderStatusItem;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of p1, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;

    iget v0, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->label:I

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    iget p2, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->label:I

    sub-int/2addr p2, v1

    iput p2, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;

    invoke-direct {p1, p0, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    .local p1, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object p2, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->result:Ljava/lang/Object;

    .local p2, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 581
    iget v1, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->label:I

    packed-switch v1, :pswitch_data_0

    .end local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local p2    # "$result":Ljava/lang/Object;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local p1    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local p2    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p2

    goto :goto_1

    :pswitch_1
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p0

    .line 582
    .local v1, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$2;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x1

    iput v4, p1, Lcom/example/cccamautoupdater/CccamAndOscamService$fetchReadersStatusList$1;->label:I

    invoke-static {v2, v3, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    if-ne v1, v0, :cond_1

    .line 581
    return-object v0

    .line 582
    :cond_1
    :goto_1
    check-cast v1, Lkotlin/Result;

    invoke-virtual {v1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object v0

    .line 646
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getAllKnownUsers()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 259
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 260
    .local v0, "out":Ljava/util/LinkedHashMap;
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "last_users_json"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    .line 261
    .local v1, "raw":Ljava/lang/String;
    :cond_0
    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .line 1107
    .local v3, "$this$getAllKnownUsers_u24lambda_u2416":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v4, 0x0

    .line 261
    .local v4, "$i$a$-runCatching-CccamAndOscamService$getAllKnownUsers$obj$1":I
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .end local v3    # "$this$getAllKnownUsers_u24lambda_u2416":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v4    # "$i$a$-runCatching-CccamAndOscamService$getAllKnownUsers$obj$1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move-object v3, v4

    :cond_1
    check-cast v3, Lorg/json/JSONObject;

    .line 262
    .local v3, "obj":Lorg/json/JSONObject;
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 263
    .local v4, "keys":Ljava/util/Iterator;
    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 264
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 265
    .local v5, "k":Ljava/lang/String;
    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "optString(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 266
    .local v6, "v":Ljava/lang/String;
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    move-object v7, v0

    check-cast v7, Ljava/util/Map;

    invoke-interface {v7, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 268
    .end local v5    # "k":Ljava/lang/String;
    .end local v6    # "v":Ljava/lang/String;
    :cond_3
    move-object v2, v0

    check-cast v2, Ljava/util/Map;

    return-object v2
.end method

.method public final getCachedLogs24h()Ljava/lang/String;
    .locals 28

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 159
    .local v1, "now":J
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "[]"

    const-string v4, "timed_logs_json"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    if-nez v0, :cond_0

    move-object v0, v3

    :cond_0
    move-object v5, v0

    .line 160
    .local v5, "raw":Ljava/lang/String;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v0, "$this$getCachedLogs24h_u24lambda_u244":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v6, 0x0

    .line 161
    .local v6, "$i$a$-runCatching-CccamAndOscamService$getCachedLogs24h$1":I
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 162
    .local v7, "arr":Lorg/json/JSONArray;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 163
    .local v8, "lines":Ljava/util/List;
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 164
    .local v9, "validObjs":Lorg/json/JSONArray;
    const/4 v10, 0x0

    .local v10, "i":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11

    :goto_0
    if-ge v10, v11, :cond_3

    .line 165
    invoke-virtual {v7, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_1

    move-wide/from16 v17, v1

    goto :goto_1

    :cond_1
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 166
    .local v12, "o":Lorg/json/JSONObject;
    const-string v13, "ts"

    invoke-virtual {v12, v13, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 167
    .local v13, "ts":J
    sub-long v15, v1, v13

    move-wide/from16 v17, v1

    .end local v1    # "now":J
    .local v17, "now":J
    :try_start_1
    iget-wide v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService;->cache24HoursMs:J

    cmp-long v1, v15, v1

    if-gtz v1, :cond_2

    .line 168
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 169
    const-string v1, "line"

    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "optString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    .end local v12    # "o":Lorg/json/JSONObject;
    .end local v13    # "ts":J
    :cond_2
    :goto_1
    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v1, v17

    goto :goto_0

    .end local v17    # "now":J
    .restart local v1    # "now":J
    :cond_3
    move-wide/from16 v17, v1

    .line 172
    .end local v1    # "now":J
    .end local v10    # "i":I
    .restart local v17    # "now":J
    invoke-direct {v0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {v9}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    move-object/from16 v19, v8

    check-cast v19, Ljava/lang/Iterable;

    const-string v1, "\n"

    move-object/from16 v20, v1

    check-cast v20, Ljava/lang/CharSequence;

    const/16 v26, 0x3e

    const/16 v27, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v27}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 160
    .end local v0    # "$this$getCachedLogs24h_u24lambda_u244":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v6    # "$i$a$-runCatching-CccamAndOscamService$getCachedLogs24h$1":I
    .end local v7    # "arr":Lorg/json/JSONArray;
    .end local v8    # "lines":Ljava/util/List;
    .end local v9    # "validObjs":Lorg/json/JSONArray;
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_2

    .end local v17    # "now":J
    .restart local v1    # "now":J
    :catchall_1
    move-exception v0

    move-wide/from16 v17, v1

    .end local v1    # "now":J
    .restart local v17    # "now":J
    :goto_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 174
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_4

    :cond_4
    move-object v3, v0

    :goto_4
    check-cast v3, Ljava/lang/String;

    .line 160
    return-object v3
.end method

.method public final getScrapedData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;
    .locals 19
    .param p1, "serverId"    # Ljava/lang/String;

    move-object/from16 v0, p1

    const-string v1, "serverId"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 222
    .local v1, "obj":Lorg/json/JSONObject;
    :cond_0
    const-string v3, "device"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v5, v3

    .line 1107
    .local v5, "it":Ljava/lang/String;
    const/4 v6, 0x0

    .line 222
    .local v6, "$i$a$-takeIf-CccamAndOscamService$getScrapedData$dev$1":I
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v8, 0x1

    const-string v9, "null"

    const/4 v10, 0x0

    if-nez v7, :cond_1

    invoke-static {v5, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    move v5, v8

    goto :goto_0

    :cond_1
    move v5, v10

    .end local v5    # "it":Ljava/lang/String;
    .end local v6    # "$i$a$-takeIf-CccamAndOscamService$getScrapedData$dev$1":I
    :goto_0
    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v2

    .line 223
    .local v3, "dev":Ljava/lang/String;
    :goto_1
    const-string v5, "user"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    .line 1107
    .local v6, "it":Ljava/lang/String;
    const/4 v7, 0x0

    .line 223
    .local v7, "$i$a$-takeIf-CccamAndOscamService$getScrapedData$usr$1":I
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_3

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    move v6, v8

    goto :goto_2

    :cond_3
    move v6, v10

    .end local v6    # "it":Ljava/lang/String;
    .end local v7    # "$i$a$-takeIf-CccamAndOscamService$getScrapedData$usr$1":I
    :goto_2
    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    move-object v5, v2

    .line 224
    .local v5, "usr":Ljava/lang/String;
    :goto_3
    const-string v6, "password"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v6, v4

    .line 1107
    .restart local v6    # "it":Ljava/lang/String;
    const/4 v7, 0x0

    .line 224
    .local v7, "$i$a$-takeIf-CccamAndOscamService$getScrapedData$pwd$1":I
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_5

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    goto :goto_4

    :cond_5
    move v8, v10

    .end local v6    # "it":Ljava/lang/String;
    .end local v7    # "$i$a$-takeIf-CccamAndOscamService$getScrapedData$pwd$1":I
    :goto_4
    if-eqz v8, :cond_6

    goto :goto_5

    :cond_6
    move-object v4, v2

    .line 225
    .local v4, "pwd":Ljava/lang/String;
    :goto_5
    if-nez v3, :cond_7

    if-nez v5, :cond_7

    if-nez v4, :cond_7

    return-object v2

    .line 226
    :cond_7
    nop

    .line 227
    nop

    .line 228
    nop

    .line 229
    nop

    .line 230
    const-string v2, "group"

    const-string v6, "1"

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 1107
    const/4 v2, 0x0

    .line 230
    .local v2, "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$1":I
    move-object v2, v6

    .end local v2    # "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$1":I
    :cond_8
    const-string v7, "ifBlank(...)"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v2

    check-cast v15, Ljava/lang/String;

    .line 231
    const-string v2, "cccVersion"

    const-string v8, "2.3.0"

    invoke-virtual {v1, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 1107
    const/4 v2, 0x0

    .line 231
    .local v2, "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$2":I
    nop

    .end local v2    # "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$2":I
    goto :goto_6

    :cond_9
    move-object v8, v2

    :goto_6
    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v16, v8

    check-cast v16, Ljava/lang/String;

    .line 232
    const-string v2, "cccMaxHops"

    const-string v8, "2"

    invoke-virtual {v1, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 1107
    const/4 v2, 0x0

    .line 232
    .local v2, "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$3":I
    nop

    .end local v2    # "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$3":I
    goto :goto_7

    :cond_a
    move-object v8, v2

    :goto_7
    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v8

    check-cast v17, Ljava/lang/String;

    .line 233
    const-string v2, "cccKeepAlive"

    invoke-virtual {v1, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 1107
    const/4 v2, 0x0

    .line 233
    .local v2, "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$4":I
    nop

    .end local v2    # "$i$a$-ifBlank-CccamAndOscamService$getScrapedData$4":I
    goto :goto_8

    :cond_b
    move-object v6, v2

    :goto_8
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v6

    check-cast v18, Ljava/lang/String;

    .line 226
    new-instance v2, Lcom/example/cccamautoupdater/OscamLineData;

    move-object v11, v2

    move-object v12, v3

    move-object v13, v5

    move-object v14, v4

    invoke-direct/range {v11 .. v18}, Lcom/example/cccamautoupdater/OscamLineData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public final getServers()Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/cccamautoupdater/ServerSource;",
            ">;"
        }
    .end annotation

    .line 89
    const-string v0, "optString(...)"

    invoke-direct/range {p0 .. p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "servers_json"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v1

    :goto_0
    move-object v1, v3

    .line 90
    .local v1, "raw":Ljava/lang/String;
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-nez v2, :cond_5

    .line 91
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p0

    check-cast v2, Lcom/example/cccamautoupdater/CccamAndOscamService;

    .local v2, "$this$getServers_u24lambda_u240":Lcom/example/cccamautoupdater/CccamAndOscamService;
    const/4 v6, 0x0

    .line 92
    .local v6, "$i$a$-runCatching-CccamAndOscamService$getServers$parsed$1":I
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 93
    .local v7, "arr":Lorg/json/JSONArray;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 94
    .local v8, "out":Ljava/util/List;
    const/4 v9, 0x0

    .local v9, "i":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    :goto_1
    if-ge v9, v10, :cond_3

    .line 95
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    if-nez v11, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 96
    .local v11, "o":Lorg/json/JSONObject;
    const-string v12, "id"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    .line 97
    .local v12, "id":Ljava/lang/String;
    const-string v13, "label"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    .line 98
    .local v13, "lbl":Ljava/lang/String;
    const-string v14, "url"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 99
    .local v14, "u":Ljava/lang/String;
    move-object v15, v12

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_2

    move-object v15, v13

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "http"

    const/4 v5, 0x0

    invoke-static {v14, v15, v4, v3, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 100
    new-instance v5, Lcom/example/cccamautoupdater/ServerSource;

    invoke-direct {v5, v12, v13, v14}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    .end local v11    # "o":Lorg/json/JSONObject;
    .end local v12    # "id":Ljava/lang/String;
    .end local v13    # "lbl":Ljava/lang/String;
    .end local v14    # "u":Ljava/lang/String;
    :cond_2
    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 103
    .end local v9    # "i":I
    :cond_3
    nop

    .line 91
    .end local v2    # "$this$getServers_u24lambda_u240":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local v6    # "$i$a$-runCatching-CccamAndOscamService$getServers$parsed$1":I
    .end local v7    # "arr":Lorg/json/JSONArray;
    .end local v8    # "out":Ljava/util/List;
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 104
    :goto_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Ljava/util/List;

    .line 91
    nop

    .line 105
    .local v0, "parsed":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x5

    if-lt v2, v5, :cond_6

    return-object v0

    .line 90
    .end local v0    # "parsed":Ljava/util/List;
    :cond_5
    const/4 v5, 0x5

    .line 108
    :cond_6
    new-array v0, v5, [Lcom/example/cccamautoupdater/ServerSource;

    new-instance v2, Lcom/example/cccamautoupdater/ServerSource;

    const-string v5, "CCcamIPTV.tv_free"

    const-string v6, "https://cccamiptv.tv/cccamfree-24h/"

    const-string v7, "iptv"

    invoke-direct {v2, v7, v5, v6}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v4

    .line 109
    new-instance v2, Lcom/example/cccamautoupdater/ServerSource;

    const-string v4, "CCcamGalaxy_free"

    const-string v5, "https://cccamgalaxy.com/cccam-free/#generator"

    const-string v6, "galaxy"

    invoke-direct {v2, v6, v4, v5}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    aput-object v2, v0, v4

    .line 108
    nop

    .line 110
    new-instance v2, Lcom/example/cccamautoupdater/ServerSource;

    const-string v4, "cccamnet"

    const-string v5, "https://cccam.net/freecccam"

    const-string v6, "net"

    invoke-direct {v2, v6, v4, v5}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v3

    .line 108
    nop

    .line 111
    new-instance v2, Lcom/example/cccamautoupdater/ServerSource;

    const-string v3, "cccamhub_free"

    const-string v4, "https://cccamhub.com/cccamfree/"

    const-string v5, "hub"

    invoke-direct {v2, v5, v3, v4}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x3

    aput-object v2, v0, v3

    .line 108
    nop

    .line 112
    new-instance v2, Lcom/example/cccamautoupdater/ServerSource;

    const-string v3, "cccampremium"

    const-string v4, "https://cccam-premium.pro/free-cccam/"

    const-string v5, "premium"

    invoke-direct {v2, v5, v3, v4}, Lcom/example/cccamautoupdater/ServerSource;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x4

    aput-object v2, v0, v3

    .line 108
    nop

    .line 107
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final hasPendingOrCached()Z
    .locals 9

    .line 238
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedMap()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    return v1

    .line 239
    :cond_0
    invoke-virtual {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getServers()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1108
    .local v2, "$i$f$any":I
    instance-of v3, v0, Ljava/util/Collection;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    move v1, v4

    goto :goto_1

    .line 1109
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/example/cccamautoupdater/ServerSource;

    .local v6, "it":Lcom/example/cccamautoupdater/ServerSource;
    const/4 v7, 0x0

    .line 239
    .local v7, "$i$a$-any-CccamAndOscamService$hasPendingOrCached$1":I
    invoke-virtual {v6}, Lcom/example/cccamautoupdater/ServerSource;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getScrapedData(Ljava/lang/String;)Lcom/example/cccamautoupdater/OscamLineData;

    move-result-object v8

    if-eqz v8, :cond_3

    move v6, v1

    goto :goto_0

    :cond_3
    move v6, v4

    .line 1109
    .end local v6    # "it":Lcom/example/cccamautoupdater/ServerSource;
    .end local v7    # "$i$a$-any-CccamAndOscamService$hasPendingOrCached$1":I
    :goto_0
    if-eqz v6, :cond_2

    goto :goto_1

    .line 1110
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_4
    move v1, v4

    .line 239
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$any":I
    :goto_1
    return v1
.end method

.method public final nowTimeStr()Ljava/lang/String;
    .locals 3

    .line 132
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 133
    .local v0, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public final pushCachedToOscam-0E7RQCE(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;

    invoke-direct {v0, p0, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p3, v0

    .local p3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 363
    iget v2, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 366
    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "onLog":Lkotlin/jvm/functions/Function1;
    .local p2, "partialFailures":Ljava/util/List;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$2;

    const/4 v5, 0x0

    invoke-direct {v4, v2, p2, p1, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$pushCachedToOscam$1;->label:I

    invoke-static {v3, v4, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "onLog":Lkotlin/jvm/functions/Function1;
    .end local p2    # "partialFailures":Ljava/util/List;
    if-ne p1, v1, :cond_1

    .line 363
    return-object v1

    .line 366
    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 415
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final removeServerAndReader-0E7RQCE(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;

    invoke-direct {v0, p0, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p3, v0

    .local p3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 551
    iget v2, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 552
    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "queryInput":Ljava/lang/String;
    .local p2, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$2;

    const/4 v5, 0x0

    invoke-direct {v4, p1, v2, p2, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$2;-><init>(Ljava/lang/String;Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$removeServerAndReader$1;->label:I

    invoke-static {v3, v4, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "queryInput":Ljava/lang/String;
    .end local p2    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v1, :cond_1

    .line 551
    return-object v1

    .line 552
    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 579
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final runFullUpdate-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;

    invoke-direct {v0, p0, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 271
    iget v2, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$2;

    const/4 v5, 0x0

    invoke-direct {v4, v2, p1, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$runFullUpdate$1;->label:I

    invoke-static {v3, v4, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 275
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final saveServers(Ljava/util/List;)V
    .locals 10
    .param p1, "servers"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/example/cccamautoupdater/ServerSource;",
            ">;)V"
        }
    .end annotation

    const-string v0, "servers"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 118
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1103
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/example/cccamautoupdater/ServerSource;

    .local v5, "it":Lcom/example/cccamautoupdater/ServerSource;
    const/4 v6, 0x0

    .line 119
    .local v6, "$i$a$-forEach-CccamAndOscamService$saveServers$1":I
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "id"

    invoke-virtual {v5}, Lcom/example/cccamautoupdater/ServerSource;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "label"

    invoke-virtual {v5}, Lcom/example/cccamautoupdater/ServerSource;->getLabel()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "url"

    invoke-virtual {v5}, Lcom/example/cccamautoupdater/ServerSource;->getUrl()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 120
    nop

    .line 1103
    .end local v5    # "it":Lcom/example/cccamautoupdater/ServerSource;
    .end local v6    # "$i$a$-forEach-CccamAndOscamService$saveServers$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 1104
    :cond_0
    nop

    .line 121
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-direct {p0}, Lcom/example/cccamautoupdater/CccamAndOscamService;->getPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "servers_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 122
    return-void
.end method

.method public final setReadersPower-0E7RQCE(ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;

    invoke-direct {v0, p0, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p3, v0

    .local p3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 417
    iget v2, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_2

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 418
    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "enable":Z
    .local p2, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$2;

    const/4 v5, 0x1

    if-eqz p1, :cond_1

    move p1, v5

    goto :goto_1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "enable":Z
    :cond_1
    const/4 p1, 0x0

    :goto_1
    const/4 v6, 0x0

    invoke-direct {v4, v2, p1, p2, v6}, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    iput v5, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$setReadersPower$1;->label:I

    invoke-static {v3, v4, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local p2    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v1, :cond_2

    .line 417
    return-object v1

    .line 418
    :cond_2
    :goto_2
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 443
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final updateSingleReader-0E7RQCE(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;

    invoke-direct {v0, p0, p3}, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p3, v0

    .local p3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 277
    iget v2, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local p3    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v0

    goto :goto_1

    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .local v2, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "label":Ljava/lang/String;
    .local p2, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$2;

    const/4 v5, 0x0

    invoke-direct {v4, v2, p1, p2, v5}, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x1

    iput v5, p3, Lcom/example/cccamautoupdater/CccamAndOscamService$updateSingleReader$1;->label:I

    invoke-static {v3, v4, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v2    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "label":Ljava/lang/String;
    .end local p2    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v1, :cond_1

    return-object v1

    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 297
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final clearOscamUsers-gIAlu-s(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->label:I

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;

    invoke-direct {v0, p0, p2}, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/coroutines/Continuation;)V

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 251
    iget v3, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->label:I

    packed-switch v3, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v1

    goto :goto_1

    :pswitch_1
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, p0

    .local v3, "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .local p1, "onLog":Lkotlin/jvm/functions/Function1;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$2;

    const/4 v6, 0x0

    invoke-direct {v5, v3, p1, v6}, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$2;-><init>(Lcom/example/cccamautoupdater/CccamAndOscamService;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x1

    iput v6, v0, Lcom/example/cccamautoupdater/CccamAndOscamService$clearOscamUsers$1;->label:I

    invoke-static {v4, v5, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v3    # "this":Lcom/example/cccamautoupdater/CccamAndOscamService;
    .end local p1    # "onLog":Lkotlin/jvm/functions/Function1;
    if-ne p1, v2, :cond_1

    return-object v2

    :cond_1
    :goto_1
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 262
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final clearSingleReaderUser(Ljava/lang/String;)V
    .locals 22
    .param p1, "label"    # Ljava/lang/String;

    .line 607
    move-object/from16 v1, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://192.168.137.4:8888/readerconfig.html?label="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 608
    .local v3, "configUrl":Ljava/lang/String;
    iget-object v0, v1, Lcom/example/cccamautoupdater/CccamAndOscamService;->client:Lokhttp3/OkHttpClient;

    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v4, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    invoke-virtual {v0, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v4

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v5, 0x0

    .line 609
    .local v5, "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v7, 0x0

    if-nez v6, :cond_0

    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    invoke-static {v4, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-void

    .line 610
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v5    # "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v6, :cond_1

    :try_start_2
    invoke-virtual {v6}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 608
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v18, v3

    goto/16 :goto_9

    .line 610
    .restart local v0    # "resp":Lokhttp3/Response;
    .restart local v5    # "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    :cond_1
    move-object v6, v7

    :goto_0
    const-string v8, ""

    if-nez v6, :cond_2

    move-object v6, v8

    .line 608
    .end local v0    # "resp":Lokhttp3/Response;
    .end local v5    # "$i$a$-use-CccamAndOscamService$clearSingleReaderUser$html$1":I
    :cond_2
    invoke-static {v4, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v0, v6

    .line 612
    .local v0, "html":Ljava/lang/String;
    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 613
    .local v4, "doc":Lorg/jsoup/nodes/Document;
    const-string v5, "form"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v5

    const-string v6, "select(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 794
    .local v9, "$i$f$firstOrNull":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lorg/jsoup/nodes/Element;

    .local v12, "it":Lorg/jsoup/nodes/Element;
    const/4 v13, 0x0

    .line 613
    .local v13, "$i$a$-firstOrNull-CccamAndOscamService$clearSingleReaderUser$form$1":I
    const-string v14, "input[name=user]"

    invoke-virtual {v12, v14}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v14

    invoke-static {v14, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    .line 794
    .end local v12    # "it":Lorg/jsoup/nodes/Element;
    .end local v13    # "$i$a$-firstOrNull-CccamAndOscamService$clearSingleReaderUser$form$1":I
    if-nez v14, :cond_3

    goto :goto_1

    .line 795
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_4
    move-object v11, v7

    .line 613
    .end local v5    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v11, Lorg/jsoup/nodes/Element;

    if-nez v11, :cond_5

    return-void

    :cond_5
    move-object v5, v11

    .line 614
    .local v5, "form":Lorg/jsoup/nodes/Element;
    new-instance v9, Lokhttp3/FormBody$Builder;

    const/4 v10, 0x1

    invoke-direct {v9, v7, v10, v7}, Lokhttp3/FormBody$Builder;-><init>(Ljava/nio/charset/Charset;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 615
    .local v9, "formBuilder":Lokhttp3/FormBody$Builder;
    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v11, Ljava/util/Set;

    .line 617
    .local v11, "addedNames":Ljava/util/Set;
    const-string v12, "input[name]"

    invoke-virtual {v5, v12}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-virtual {v12}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const-string v13, "iterator(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const-string v15, "name"

    const-string v7, "Save"

    const-string v10, "attr(...)"

    move-object/from16 v17, v0

    .end local v0    # "html":Ljava/lang/String;
    .local v17, "html":Ljava/lang/String;
    const-string v0, "action"

    const-string v2, "value"

    if-eqz v14, :cond_14

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 618
    .local v14, "input":Lorg/jsoup/nodes/Element;
    invoke-virtual {v14, v15}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 619
    .local v15, "name":Ljava/lang/String;
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v18, v15

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    if-nez v18, :cond_13

    invoke-interface {v11, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_6

    move-object/from16 v2, p1

    move-object/from16 v0, v17

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto :goto_2

    .line 620
    :cond_6
    move-object/from16 v18, v3

    .end local v3    # "configUrl":Ljava/lang/String;
    .local v18, "configUrl":Ljava/lang/String;
    const-string v3, "type"

    invoke-virtual {v14, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v4

    .end local v4    # "doc":Lorg/jsoup/nodes/Document;
    .local v19, "doc":Lorg/jsoup/nodes/Document;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 621
    .local v3, "type":Ljava/lang/String;
    nop

    .line 622
    const-string v4, "user"

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 623
    invoke-virtual {v9, v15, v8}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 624
    invoke-interface {v11, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto :goto_2

    .line 626
    :cond_7
    const-string v4, "checkbox"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    move-object/from16 v20, v8

    const-string v8, "ifEmpty(...)"

    move-object/from16 v21, v12

    const-string v12, "checked"

    if-eqz v4, :cond_b

    invoke-virtual {v14, v12}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 627
    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_8

    const/4 v7, 0x1

    goto :goto_3

    :cond_8
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_9

    .line 768
    const/4 v0, 0x0

    .line 627
    .local v0, "$i$a$-ifEmpty-CccamAndOscamService$clearSingleReaderUser$1":I
    nop

    .end local v0    # "$i$a$-ifEmpty-CccamAndOscamService$clearSingleReaderUser$1":I
    const-string v0, "1"

    :cond_9
    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v9, v15, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 628
    invoke-interface {v11, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 626
    :cond_a
    move-object/from16 v2, p1

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 630
    :cond_b
    const-string v4, "radio"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v14, v12}, Lorg/jsoup/nodes/Element;->hasAttr(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 631
    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v15, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 632
    invoke-interface {v11, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 630
    :cond_c
    move-object/from16 v2, p1

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    const/4 v10, 0x1

    goto/16 :goto_2

    .line 634
    :cond_d
    const-string v4, "submit"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x1

    invoke-static {v4, v7, v12}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_f

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_4

    :cond_e
    move-object/from16 v2, p1

    move v10, v12

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 635
    :cond_f
    :goto_4
    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_10

    move/from16 v16, v12

    goto :goto_5

    :cond_10
    const/16 v16, 0x0

    :goto_5
    if-eqz v16, :cond_11

    .line 768
    const/4 v0, 0x0

    .line 635
    .local v0, "$i$a$-ifEmpty-CccamAndOscamService$clearSingleReaderUser$2":I
    nop

    .end local v0    # "$i$a$-ifEmpty-CccamAndOscamService$clearSingleReaderUser$2":I
    goto :goto_6

    :cond_11
    move-object v7, v0

    :goto_6
    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v9, v15, v7}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 636
    invoke-interface {v11, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move v10, v12

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 639
    :cond_12
    const/4 v12, 0x1

    invoke-virtual {v14, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v15, v0}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 640
    invoke-interface {v11, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move v10, v12

    move-object/from16 v0, v17

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v8, v20

    move-object/from16 v12, v21

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 619
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .local v3, "configUrl":Ljava/lang/String;
    .restart local v4    # "doc":Lorg/jsoup/nodes/Document;
    :cond_13
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v8

    move-object/from16 v21, v12

    const/4 v12, 0x1

    .end local v3    # "configUrl":Ljava/lang/String;
    .end local v4    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local v19    # "doc":Lorg/jsoup/nodes/Document;
    move-object/from16 v2, p1

    move v10, v12

    move-object/from16 v0, v17

    move-object/from16 v12, v21

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 644
    .end local v14    # "input":Lorg/jsoup/nodes/Element;
    .end local v15    # "name":Ljava/lang/String;
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v3    # "configUrl":Ljava/lang/String;
    .restart local v4    # "doc":Lorg/jsoup/nodes/Document;
    :cond_14
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    .end local v3    # "configUrl":Ljava/lang/String;
    .end local v4    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local v19    # "doc":Lorg/jsoup/nodes/Document;
    const-string v3, "select[name]"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_15
    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 645
    .local v4, "select":Lorg/jsoup/nodes/Element;
    invoke-virtual {v4, v15}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 646
    .local v8, "name":Ljava/lang/String;
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v12, v8

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_15

    invoke-interface {v11, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_16

    goto :goto_7

    .line 647
    :cond_16
    const-string v12, "option[selected]"

    invoke-virtual {v4, v12}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-static {v12, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/util/List;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/jsoup/nodes/Element;

    if-nez v12, :cond_17

    const-string v12, "option"

    invoke-virtual {v4, v12}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-static {v12, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/util/List;

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/jsoup/nodes/Element;

    .line 648
    .local v12, "opt":Lorg/jsoup/nodes/Element;
    :cond_17
    if-eqz v12, :cond_15

    .line 649
    invoke-virtual {v12, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v8, v13}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 650
    invoke-interface {v11, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 653
    .end local v4    # "select":Lorg/jsoup/nodes/Element;
    .end local v8    # "name":Ljava/lang/String;
    .end local v12    # "opt":Lorg/jsoup/nodes/Element;
    :cond_18
    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_19

    invoke-virtual {v9, v0, v7}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    .line 654
    :cond_19
    invoke-virtual {v5, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 768
    const/4 v0, 0x0

    .line 654
    .local v0, "$i$a$-ifBlank-CccamAndOscamService$clearSingleReaderUser$postUrl$1":I
    nop

    .end local v0    # "$i$a$-ifBlank-CccamAndOscamService$clearSingleReaderUser$postUrl$1":I
    const-string v0, "readerconfig.html"

    :cond_1a
    check-cast v0, Ljava/lang/String;

    .local v0, "a":Ljava/lang/String;
    const/4 v2, 0x0

    .line 655
    .local v2, "$i$a$-let-CccamAndOscamService$clearSingleReaderUser$postUrl$2":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "http"

    const/4 v4, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v0, v3, v6, v4, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_8

    :cond_1b
    const-string v3, "/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "http://192.168.137.4:8888/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    .line 654
    .end local v0    # "a":Ljava/lang/String;
    .end local v2    # "$i$a$-let-CccamAndOscamService$clearSingleReaderUser$postUrl$2":I
    :goto_8
    nop

    .line 657
    .local v0, "postUrl":Ljava/lang/String;
    iget-object v2, v1, Lcom/example/cccamautoupdater/CccamAndOscamService;->client:Lokhttp3/OkHttpClient;

    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v9}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v4

    check-cast v4, Lokhttp3/RequestBody;

    invoke-virtual {v3, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    invoke-virtual {v2, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 658
    return-void

    .line 608
    .end local v0    # "postUrl":Ljava/lang/String;
    .end local v5    # "form":Lorg/jsoup/nodes/Element;
    .end local v9    # "formBuilder":Lokhttp3/FormBody$Builder;
    .end local v11    # "addedNames":Ljava/util/Set;
    .end local v17    # "html":Ljava/lang/String;
    .end local v18    # "configUrl":Ljava/lang/String;
    .end local v19    # "doc":Lorg/jsoup/nodes/Document;
    .restart local v3    # "configUrl":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v18, v3

    move-object v2, v0

    .end local v3    # "configUrl":Ljava/lang/String;
    .end local p1    # "label":Ljava/lang/String;
    :goto_9
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .restart local v18    # "configUrl":Ljava/lang/String;
    .restart local p1    # "label":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v3, v0

    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public static final synthetic access$clearSingleReaderUser(Lcom/example/cccamautoupdater/CccamAndOscamService;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lcom/example/cccamautoupdater/CccamAndOscamService;
    .param p1, "label"    # Ljava/lang/String;

    .line 56
    invoke-direct {p0, p1}, Lcom/example/cccamautoupdater/CccamAndOscamService;->clearSingleReaderUser(Ljava/lang/String;)V

    return-void
.end method
