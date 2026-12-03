import Toybox.Lang;
import Toybox.Test;

(:test)
module BusClockTests {
    (:test)
    function testLocalCountdownAndFreshCorrections(logger as Logger) as Boolean {
        var value = "1|26|1796270000|1796270600";
        Test.assertEqual(BusClock.minutes(value,"26",1796270300),5);
        Test.assertEqual(BusClock.minutes(value,"26",1796270540),1);
        Test.assertEqual(BusClock.minutes("1|26|1796270540|1796270900","26",1796270540),6);
        Test.assertEqual(BusClock.minutes("1|26|1796270540|1796270570","26",1796270540),1);
        return true;
    }
    (:test)
    function testExpiredMalformedWrongRouteAndNextBus(logger as Logger) as Boolean {
        Test.assertEqual(BusClock.minutes("1|26|1796270000|1796270600","26",1796270631),-1);
        Test.assertEqual(BusClock.minutes("1|26|1796270000|1796270600|1796271200","26",1796270631),10);
        Test.assertEqual(BusClock.minutes("1|26|1796270000|1796270600","5B",1796270300),-1);
        Test.assertEqual(BusClock.minutes("1|26|0|1796270600","26",1796270300),-1);
        Test.assertEqual(BusClock.minutes("1|26|1796270000|bad","26",1796270300),-1);
        Test.assertEqual(BusClock.minutes("1|26|1796270000|1796270600","26",1796273601),-1);
        return true;
    }
}
