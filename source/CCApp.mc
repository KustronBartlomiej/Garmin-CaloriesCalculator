import Toybox.Application;
import Toybox.Application.Storage;
import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.Time;
import Toybox.Time.Gregorian;

class CCApp extends Application.AppBase {

    var eaten as Number = 0;
    var limit as Number = 2000;
    var lastEntry as Number = 0;

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state as Dictionary?) as Void {
        var storedLimit = Storage.getValue("limit");
        limit = (storedLimit instanceof Number) ? storedLimit as Number : 2000;

        var storedLast = Storage.getValue("lastEntry");
        lastEntry = (storedLast instanceof Number) ? storedLast as Number : 0;

        var todayKey = _getTodayKey();
        var storedDate = Storage.getValue("lastResetDate");

        if ((storedDate instanceof Number) && (storedDate as Number) == todayKey) {
            var storedEaten = Storage.getValue("eaten");
            eaten = (storedEaten instanceof Number) ? storedEaten as Number : 0;
        } else {
            eaten = 0;
            lastEntry = 0;
            Storage.setValue("eaten", 0);
            Storage.setValue("lastEntry", 0);
            Storage.setValue("lastResetDate", todayKey);
        }
    }

    function onStop(state as Dictionary?) as Void {
        Storage.setValue("eaten", eaten);
        Storage.setValue("lastEntry", lastEntry);
    }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new CCView(), new CCDelegate() ];
    }

    function getGlanceView() as [WatchUi.GlanceView] or [WatchUi.GlanceView, WatchUi.GlanceViewDelegate] or Null {
        return [ new GlanceView() ];
    }

    function addProduct(kcalPer100g as Number, grams as Number) as Void {
        var kcal = kcalPer100g * grams / 100;
        lastEntry = kcal;
        eaten += kcal;
        Storage.setValue("eaten", eaten);
        Storage.setValue("lastEntry", lastEntry);
        WatchUi.requestUpdate();
    }

    function undoLast() as Void {
        if (lastEntry > 0) {
            eaten -= lastEntry;
            if (eaten < 0) { eaten = 0; }
            lastEntry = 0;
            Storage.setValue("eaten", eaten);
            Storage.setValue("lastEntry", 0);
            WatchUi.requestUpdate();
        }
    }

    function setLimit(newLimit as Number) as Void {
        limit = newLimit;
        Storage.setValue("limit", limit);
        WatchUi.requestUpdate();
    }

    function _getTodayKey() as Number {
        var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        var y = (today.year instanceof Number) ? today.year as Number : 0;
        var m = (today.month instanceof Number) ? today.month as Number : 0;
        var d = (today.day instanceof Number) ? today.day as Number : 0;
        return y * 10000 + m * 100 + d;
    }
}

function getApp() as CCApp {
    return Application.getApp() as CCApp;
}
