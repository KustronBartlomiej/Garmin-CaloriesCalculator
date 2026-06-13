import Toybox.Application;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class CCView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    function onLayout(dc as Dc) as Void {
    }

    function onShow() as Void {
    }

    function onUpdate(dc as Dc) as Void {
        var app = getApp();
        var eaten = app.eaten;
        var limit = app.limit;
        var remaining = limit - eaten;
        var pct = (limit > 0) ? (eaten * 100 / limit) : 0;
        var pctCapped = pct > 100 ? 100 : pct;
        var overLimit = remaining < 0;

        var w = dc.getWidth();
        var h = dc.getHeight();
        var cx = w / 2;

        // All positions scaled relative to base 260px
        // Formula: w * X / 260  or  h * Y / 260

        dc.setColor(0x0A0F1E, 0x0A0F1E);
        dc.clear();

        var accentColor = overLimit ? 0xFF3D00 : 0xFF6B2B;

        // ---- TOP HINT ----
        dc.setColor(0xFF6B2B, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h * 14 / 260, Graphics.FONT_SMALL, "add", Graphics.TEXT_JUSTIFY_CENTER);

        // ---- MAIN CARD ----
        dc.setColor(0x0D2137, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(
            w * 20 / 260, h * 48 / 260,
            w * 220 / 260, h * 110 / 260,
            w * 12 / 260
        );

        // Calories eaten
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w * 38 / 260, h * 55 / 260, Graphics.FONT_NUMBER_MEDIUM, eaten.toString(), Graphics.TEXT_JUSTIFY_LEFT);

        // "eaten"
        dc.setColor(0xB0BEC5, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w * 38 / 260, h * 112 / 260, Graphics.FONT_TINY, "eaten", Graphics.TEXT_JUSTIFY_LEFT);

        // "XXXX left"
        dc.setColor(accentColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(w * 38 / 260, h * 130 / 260, Graphics.FONT_TINY, remaining.toString() + " left", Graphics.TEXT_JUSTIFY_LEFT);

        // ---- GAUGE % ----
        var pcx = w * 196 / 260;
        var pcy = h * 95 / 260;
        var pr  = w * 28 / 260;
        var pw  = w * 6 / 260;
        if (pw < 3) { pw = 3; }

        dc.setColor(0x1A3A52, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(pw);
        dc.drawArc(pcx, pcy, pr, Graphics.ARC_CLOCKWISE, 225, 315);

        if (pctCapped >= 100) {
            dc.setColor(0xFF3D00, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(pw);
            dc.drawArc(pcx, pcy, pr, Graphics.ARC_CLOCKWISE, 225, 315);
        } else if (pctCapped > 0) {
            dc.setColor(0xFF6B2B, Graphics.COLOR_TRANSPARENT);
            dc.setPenWidth(pw);
            dc.drawArc(pcx, pcy, pr, Graphics.ARC_CLOCKWISE, 225, 225 - pctCapped * 270 / 100);
        }

        dc.setPenWidth(1);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(pcx, pcy - h * 10 / 260, Graphics.FONT_TINY, pct.toString() + "%", Graphics.TEXT_JUSTIFY_CENTER);

        // ---- BOTTOM CARDS ----
        var cardY = h * 170 / 260;
        var cardH = h * 52 / 260;
        var c1x   = w * 20 / 260;
        var c2x   = w * 136 / 260;
        var cw    = w * 104 / 260;
        var cr    = w * 10 / 260;

        dc.setColor(0x0D2137, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(c1x, cardY, cw, cardH, cr);
        dc.fillRoundedRectangle(c2x, cardY, cw, cardH, cr);

        // Left
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(c1x + cw / 2, cardY + h * 4 / 260, Graphics.FONT_TINY, "Left", Graphics.TEXT_JUSTIFY_CENTER);
        dc.setColor(accentColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(c1x + cw / 2, cardY + h * 24 / 260, Graphics.FONT_TINY, remaining.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // Limit
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(c2x + cw / 2, cardY + h * 4 / 260, Graphics.FONT_TINY, "Limit", Graphics.TEXT_JUSTIFY_CENTER);
        dc.setColor(0x4DD0E1, Graphics.COLOR_TRANSPARENT);
        dc.drawText(c2x + cw / 2, cardY + h * 24 / 260, Graphics.FONT_TINY, limit.toString(), Graphics.TEXT_JUSTIFY_CENTER);

        // ---- BOTTOM HINT ----
        dc.setColor(0x78909C, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, h - h * 30 / 260, Graphics.FONT_SMALL, "undo", Graphics.TEXT_JUSTIFY_CENTER);
    }

    function onHide() as Void {
    }
}
