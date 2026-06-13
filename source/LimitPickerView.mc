import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class LimitPickerView extends WatchUi.View {

    var _tempLimit as Number = 2000;

    function initialize() {
        View.initialize();
        _tempLimit = getApp().limit;
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        _tempLimit = getApp().limit;
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        dc.setColor(0x0A0F1E, 0x0A0F1E);
        dc.clear();

        // Title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 28 / 260, Graphics.FONT_SMALL, "Daily limit", Graphics.TEXT_JUSTIFY_CENTER);

        // Large number
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy - h * 45 / 260, Graphics.FONT_NUMBER_MEDIUM, _tempLimit.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // "kcal"
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy + h * 15 / 260, Graphics.FONT_TINY, "kcal", Graphics.TEXT_JUSTIFY_CENTER);

        // -100 / +100
        dc.setColor(0x546E7A, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx - w * 72 / 260, cy + h * 5 / 260, Graphics.FONT_SMALL, "-100", Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(0x66BB6A, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx + w * 72 / 260, cy + h * 5 / 260, Graphics.FONT_SMALL, "+100", Graphics.TEXT_JUSTIFY_CENTER);

        // Przycisk Save
        var btnH = h * 44 / 260;
        var btnW = w * 190 / 260;
        var btnY = h - h * 60 / 260;
        var btnX = cx - btnW / 2;

        dc.setColor(0x1E88E5, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(btnX, btnY, btnW, btnH, btnH / 2);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, btnY + h * 11 / 260, Graphics.FONT_SMALL, "Save", Graphics.TEXT_JUSTIFY_CENTER);
    }

    function onHide() as Void {
    }

    function increase() as Void {
        _tempLimit += 100;
        if (_tempLimit > 9900) { _tempLimit = 9900; }
        WatchUi.requestUpdate();
    }

    function decrease() as Void {
        _tempLimit -= 100;
        if (_tempLimit < 100) { _tempLimit = 100; }
        WatchUi.requestUpdate();
    }

    function save() as Void {
        getApp().setLimit(_tempLimit);
    }
}
