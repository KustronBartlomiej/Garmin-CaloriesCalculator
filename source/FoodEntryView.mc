import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class FoodEntryView extends WatchUi.View {

    var _kcalPer100g as Number = 100;

    function initialize() {
        View.initialize();
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
        WatchUi.requestUpdate();
    }

    function onUpdate(dc as Dc) as Void {
        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        dc.setColor(0x0A0F1E, 0x0A0F1E);
        dc.clear();

        // Step indicator
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 10 / 260, Graphics.FONT_TINY, "Step 1 of 2", Graphics.TEXT_JUSTIFY_CENTER);

        // Title
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 30 / 260, Graphics.FONT_SMALL, "kcal / 100g", Graphics.TEXT_JUSTIFY_CENTER);

        // Large number
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy - h * 42 / 260, Graphics.FONT_NUMBER_MEDIUM, _kcalPer100g.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // -25 / +25
        dc.setColor(0x546E7A, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx - w * 72 / 260, cy + h * 8 / 260, Graphics.FONT_SMALL, "-25", Graphics.TEXT_JUSTIFY_CENTER);
        dc.setColor(0xFF6B2B, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx + w * 72 / 260, cy + h * 8 / 260, Graphics.FONT_SMALL, "+25", Graphics.TEXT_JUSTIFY_CENTER);

        // Next button
        var btnH = h * 44 / 260;
        var btnW = w * 190 / 260;
        var btnY = h - h * 60 / 260;
        var btnX = cx - btnW / 2;

        dc.setColor(0xFF6B2B, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(btnX, btnY, btnW, btnH, btnH / 2);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, btnY + h * 11 / 260, Graphics.FONT_SMALL, "Next", Graphics.TEXT_JUSTIFY_CENTER);
    }

    function onHide() as Void {
    }

    function increase() as Void {
        _kcalPer100g += 25;
        if (_kcalPer100g > 900) { _kcalPer100g = 900; }
        WatchUi.requestUpdate();
    }

    function decrease() as Void {
        _kcalPer100g -= 25;
        if (_kcalPer100g < 25) { _kcalPer100g = 25; }
        WatchUi.requestUpdate();
    }

    function getKcalPer100g() as Number {
        return _kcalPer100g;
    }
}
