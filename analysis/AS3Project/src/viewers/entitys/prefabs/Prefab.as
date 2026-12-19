package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import flash.display.DisplayObjectContainer;
   import flash.utils.getDefinitionByName;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.DungeonItemVO;
   import models.vo.ResourceVO;
   
   public class Prefab
   {
      
      public static var objs:Array = [];
      
      public function Prefab()
      {
         super();
      }
      
      public static function Build(param1:DisplayObjectContainer, param2:ObjectVO) : Item
      {
         var _loc7_:ResourceVO = null;
         var _loc5_:int = 0;
         var _loc3_:DungeonItemVO = null;
         var _loc4_:Class = getDefinitionByName(param2.properties.script) as Class;
         var _loc6_:Item = new _loc4_();
         _loc6_.position = new Vector2D(param2.x + param2.width / 2,param2.y + param2.height);
         _loc6_.name = param2.name;
         param1.addChild(_loc6_.display);
         _loc6_.properties = param2;
         if(param2.properties.hasOwnProperty("visible") && param2.properties.visible == "0")
         {
            _loc6_.display.visible = false;
         }
         if(param2.properties.hasOwnProperty("itemId"))
         {
            _loc5_ = int(param2.properties.itemId);
            _loc3_ = ManModelManager.getIns().getItemById(_loc5_);
            if(_loc3_)
            {
               _loc7_ = ResourceManager.getIns().getResourcesByID(_loc3_.resourcesId);
            }
         }
         _loc6_.setResource(_loc7_);
         _loc6_.draw();
         return _loc6_;
      }
      
      public static function add(param1:Object) : void
      {
         Prefab.objs.push(param1);
      }
      
      public static function getObjByName(param1:String) : *
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < objs.length)
         {
            if(objs[_loc2_].name == param1)
            {
               return objs[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function clear() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < objs.length)
         {
            objs[_loc1_].destroy();
            _loc1_++;
         }
         objs.length = 0;
      }
      
      public static function remove(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < objs.length)
         {
            if(objs[_loc2_] == param1)
            {
               objs.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
   }
}

