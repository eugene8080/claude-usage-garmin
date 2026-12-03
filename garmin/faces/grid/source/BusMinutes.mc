import Toybox.Lang;

// Public bus complications use a numeric minute value and unit "m".
// Keep them separate from percent meters and unknown third-party readings.
module BusMinutes {
    function numeric(value) as Boolean {
        return value instanceof Number || value instanceof Long || value instanceof Float || value instanceof Double;
    }
    function text(value) as String {
        if (!numeric(value) || value < 0) { return "--"; }
        return value == 0 ? "DUE" : value.toNumber().toString() + "M";
    }
    function fraction(value) as Float {
        if (!numeric(value) || value <= 0) { return 0.0; }
        var result = value.toFloat() / 20.0;
        return result > 1.0 ? 1.0 : result;
    }
}
