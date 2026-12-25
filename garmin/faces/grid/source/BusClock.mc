import Toybox.Complications;
import Toybox.Lang;
import Toybox.Math;

// Private HK Bus wire value: 1|route|fetchedEpoch|arrivalEpoch[|arrivalEpoch...].
// Public complications remain numeric minutes for other watch-face consumers.
module BusClock {
    var _ids as Dictionary = {};
    var _lastScan as Number = 0;

    function read(label, route, now as Number) as Number {
        var key = label != null && label.equals("HK Bus preset 1") ? "HK Bus clock 1"
            : label != null && label.equals("HK Bus preset 2") ? "HK Bus clock 2" : null;
        if (key == null) { return -1; }
        if (_ids[key] == null && (now - _lastScan >= 60 || _lastScan == 0)) {
            _lastScan = now;
            try {
                var iterator = Complications.getComplications();
                var comp = iterator.next();
                while (comp != null) {
                    if (comp.longLabel != null && (comp.longLabel.equals("HK Bus clock 1") || comp.longLabel.equals("HK Bus clock 2"))) {
                        _ids[comp.longLabel] = comp.complicationId;
                    }
                    comp = iterator.next();
                }
            } catch (error) {}
        }
        if (_ids[key] == null) { return -1; }
        try { return minutes(Complications.getComplication(_ids[key]).value, route, now); }
        catch (error) { _ids.remove(key); return -1; }
    }

    function minutes(value, route, now as Number) as Number {
        if (!(value instanceof String) || value.length() > 100) { return -1; }
        var fields = [] as Array<String>;
        var tail = value as String;
        var split = tail.find("|");
        while (split != null) {
            fields.add(tail.substring(0, split) as String); tail = tail.substring(split + 1, tail.length()) as String;
            split = tail.find("|");
        }
        fields.add(tail);
        if (fields.size() < 3 || fields.size() > 6 || !fields[0].equals("1") || route == null || !fields[1].equals(route)) { return -1; }
        try {
            var fetched = fields[2].toNumber();
            if (fetched == null || !fetched.toString().equals(fields[2]) || fetched <= 0 || fetched - now > 120 || now - fetched > 3600) { return -1; }
            var previous = 0; var next = 0;
            for (var i = 3; i < fields.size(); i++) {
                var arrival = fields[i].toNumber();
                if (arrival == null || !arrival.toString().equals(fields[i]) || arrival <= 0 || arrival < previous || arrival > fetched + 86400) { return -1; }
                previous = arrival;
                if (next == 0 && arrival >= now - 30) { next = arrival; }
            }
            if (next == 0) { return -1; }
            var remaining = Math.ceil((next - now) / 60.0).toNumber();
            return remaining < 0 ? 0 : remaining;
        } catch (error) { return -1; }
    }
}
