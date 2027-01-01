package modules.utils
{
   /** Text only. Keep original values for comparisons, persistence and combat. */
   public final class PercentText
   {
      public static function ratio(value:Number) : String
      {
         return points(value * 100);
      }

      // The smallest attribute increment is 0.0001 (0.01 percentage points).
      public static function points(value:Number) : String
      {
         if(!isFinite(value)) return "----";
         // Allow for representation error at a half-step such as 7.005.
         var hundredths:Number = Math.round(Math.abs(value) * 100 + 1e-9);
         return (value < 0 && hundredths != 0 ? "-" : "") + String(hundredths / 100) + "%";
      }
   }
}
