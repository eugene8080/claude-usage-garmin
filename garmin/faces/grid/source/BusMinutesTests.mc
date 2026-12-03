import Toybox.Test;
import Toybox.Lang;

(:test)
module BusMinutesTests {
    (:test)
    function testTwentyMinuteRing(logger as Logger) as Boolean {
        Test.assertEqual(BusMinutes.fraction(5),0.25);
        Test.assertEqual(BusMinutes.fraction(10),0.5);
        Test.assertEqual(BusMinutes.fraction(15),0.75);
        Test.assertEqual(BusMinutes.fraction(20),1.0);
        Test.assertEqual(BusMinutes.fraction(27),1.0);
        Test.assertEqual(BusMinutes.fraction(null),0.0);
        return true;
    }
    (:test)
    function testMinuteTextAndMissingValues(logger as Logger) as Boolean {
        Test.assertEqual(BusMinutes.text(11),"11M");
        Test.assertEqual(BusMinutes.text(0),"DUE");
        Test.assertEqual(BusMinutes.text(null),"--");
        Test.assertEqual(BusMinutes.text(-1),"--");
        Test.assertEqual(BusMinutes.text("11m"),"--");
        return true;
    }
}
