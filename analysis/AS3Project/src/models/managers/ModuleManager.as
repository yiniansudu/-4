package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import modules.IModule;
   import modules.MediatorBasic;
   
   public class ModuleManager extends Singleton
   {
      
      private var _module:Dictionary = new Dictionary();
      
      public function ModuleManager()
      {
         super();
      }
      
      public static function getIns() : ModuleManager
      {
         return Singleton.getIns(ModuleManager);
      }
      
      public function add(param1:IModule) : void
      {
         _module[param1.moduleName] = param1;
      }
      
      public function remove(param1:IModule) : void
      {
         if(_module[param1.moduleName])
         {
            delete _module[param1.moduleName];
         }
      }
      
      public function removeAll() : void
      {
         for(var _loc1_:String in _module)
         {
            MediatorBasic(_module[_loc1_]).removeMySelf();
            delete _module[_loc1_];
         }
      }
      
      public function get module() : Dictionary
      {
         return _module;
      }
      
      public function hasModule(param1:String) : Boolean
      {
         return _module[param1] ? true : false;
      }
   }
}

