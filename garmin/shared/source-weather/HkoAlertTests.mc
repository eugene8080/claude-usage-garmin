import Toybox.Lang;
import Toybox.Test;

//! Unit tests for Hko.alertsOf(): which two warnings the faces show, in what order, and the "+N".
//! (:test) code is compiled only into a --unit-test build, never into a sideloaded .prg.
//!
//! Run (simulator open), with either face:
//!   monkeyc -f garmin/faces/grid/monkey.jungle -o <dir>/test.prg -y <key> -d fenix847mm --unit-test
//!   monkeydo <dir>/test.prg fenix847mm /t
(:test)
module HkoAlertTests {

    const NOW = 1798220000;

    function store(codes as Array<String>) as Dictionary {
        return { "w" => codes, "wf" => NOW - 60 };
    }

    //! The pair in force on 2026-12-25: MONSOON before COLD (Hko.ALERTS order), nothing more.
    (:test)
    function testMonsoonAndCold(logger as Logger) as Boolean {
        var a = Hko.alertsOf(store(["WCOLD", "WMSGNL"]), NOW) as Array;
        Test.assertEqual((a[0] as Array)[0], "MONSOON");
        Test.assertEqual((a[1] as Array)[0], "COLD");
        Test.assertEqual(a[2], 0);
        Test.assertEqual(Hko.moreText(a[2] as Number), "");
        return true;
    }

    //! Priority, not the list's order, picks the two; the rest is counted.
    (:test)
    function testPriorityAndMore(logger as Logger) as Boolean {
        var a = Hko.alertsOf(store(["WFIREY", "WTS", "TC8NE", "WRAINA"]), NOW) as Array;
        Test.assertEqual((a[0] as Array)[0], "T8 NE");
        Test.assertEqual((a[0] as Array)[1], 2);
        Test.assertEqual((a[1] as Array)[0], "AMBER RAIN");
        Test.assertEqual(a[2], 2);
        Test.assertEqual(Hko.moreText(2), " +2");
        return true;
    }

    //! One known warning: no second; an unknown code is counted, never named.
    (:test)
    function testOneKnownPlusUnknown(logger as Logger) as Boolean {
        var a = Hko.alertsOf(store(["WNEWCODE", "WHOT"]), NOW) as Array;
        Test.assertEqual((a[0] as Array)[0], "VERY HOT");
        Test.assert(a[1] == null);
        Test.assertEqual(a[2], 1);
        return true;
    }

    //! Nothing to show: no list, an empty list, only unknown codes, or a list past WARN_MAX_AGE.
    (:test)
    function testNothingToShow(logger as Logger) as Boolean {
        Test.assert(Hko.alertsOf(null, NOW) == null);
        Test.assert(Hko.alertsOf(store([] as Array<String>), NOW) == null);
        Test.assert(Hko.alertsOf(store(["WNEWCODE"]), NOW) == null);
        Test.assert(Hko.alertsOf({ "w" => ["WHOT"], "wf" => NOW - Hko.WARN_MAX_AGE - 1 }, NOW) == null);
        return true;
    }
}
