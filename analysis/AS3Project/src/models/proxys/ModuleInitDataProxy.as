package models.proxys
{
   public class ModuleInitDataProxy extends RequestProxy
   {
      
      public static const NAME:String = "ModuleInitDataProxy";
      
      public var backFun:Function;
      
      public function ModuleInitDataProxy()
      {
         super("ModuleInitDataProxy",null);
      }
      
      public function execute(param1:String) : void
      {
         switch(param1)
         {
            case "teacherStudent":
               sendMessage("scene.socialHandler.getSocialInfo",backFunction);
               return;
            case "teacherStudent":
               sendMessage("",backFunction);
               return;
            default:
               backFunction(null);
               return;
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         this.backFun(param1);
      }
   }
}

