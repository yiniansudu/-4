package utils
{
   public class CollisionGroup
   {
      
      public static const NONE:int = 0;
      
      public static const ROLE1:int = 1;
      
      public static const ROLE2:int = 2;
      
      public static const MONSTER:int = 128;
      
      public static const FLOOR:int = 256;
      
      public static const WALL:int = 1024;
      
      public static const GROUND:int = 2048;
      
      public static const DROP_ITEM:int = 4096;
      
      public static const CREATE_MONSTER:int = 512;
      
      public static const EDGE:int = 8192;
      
      public static const EDGE_ROLE:int = 16384;
      
      public static const ITEM:int = 32768;
      
      public static const NPC:int = 65536;
      
      public static const OTHER1:int = 131072;
      
      public static const WALL2:int = 262144;
      
      public static const SKILL_ROLE:int = 524288;
      
      public static const SKILL_MONSTER:int = 1048576;
      
      public static const edgeFly:int = 2097152;
      
      public function CollisionGroup()
      {
         super();
      }
   }
}

