package
{
   public class LocalServerMagicweaponIDtoID
   {
      
      private static var idArrays:Array = [[419000001,429000003,439000005],[419000002,429000004,439000006],[429000001,439000007,449000009],[429000002,439000008,449000011],[439000001,449000013,469000001],[439000002,469000022,469000020,469000021],[439000003,449000015,469000002],[439000004,449000016,469000004],[449000008,469000017,469000018],[449000010,469000010],[449000012,469000011],[449000014,469000019],[469000003,469000023],[469000015,469000024],[449000018,489000001],[449000019,489000002],[449000020,489000005],[499110101,499110201],[499210101,499210201],[499120101,499120201],[499130101,499130201]];
      
      public function LocalServerMagicweaponIDtoID()
      {
         super();
      }
      
      public static function addIDToArray(arrayIndex:int, id:int) : void
      {
         if(arrayIndex >= 0 && arrayIndex < idArrays.length)
         {
            idArrays[arrayIndex].push(id);
         }
      }
      
      public static function findNewItemID(id:int) : int
      {
         var i:int = 0;
         while(i < idArrays.length)
         {
            var currentArray:Array = idArrays[i] as Array;
            var index:int = currentArray.indexOf(id);
            if(index != -1 && index + 1 < currentArray.length)
            {
               return currentArray[index + 1];
            }
            i++;
         }
         return -1;
      }
   }
}

