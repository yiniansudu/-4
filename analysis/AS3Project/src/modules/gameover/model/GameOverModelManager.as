package modules.gameover.model
{
   import com.game.utils.Singleton;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.BuffRewardVo;
   import models.vo.module.ItemVoManager;
   
   public class GameOverModelManager extends Singleton
   {
      
      public function GameOverModelManager()
      {
         super();
      }
      
      public static function getIns() : GameOverModelManager
      {
         return Singleton.getIns(GameOverModelManager);
      }
      
      public function getBuffEffect(param1:String, param2:int, param3:Boolean = false) : *
      {
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:Array = null;
         var _loc5_:BuffRewardVo = ItemVoManager.getIns().getBuffRewardVoById(int(param1));
         if(!_loc5_)
         {
            throw new Error("找不到BuffRewardVo_id=" + param1);
         }
         var _loc6_:Array = _loc5_.integral.split(";");
         var _loc9_:Array = _loc5_.buffSceneId.split(";");
         var _loc7_:Number = 0;
         _loc11_ = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc8_ = _loc6_[_loc11_].split("-");
            if(param2 >= int(_loc8_[0]) && param2 <= int(_loc8_[1]))
            {
               _loc4_ = int(_loc9_[_loc11_]);
               break;
            }
            _loc11_++;
         }
         var _loc10_:BuffSceneConfigVo = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc4_);
         if(param3 == false)
         {
            if(_loc10_)
            {
               return _loc10_.buffEffect;
            }
            return 0;
         }
         if(_loc10_)
         {
            return _loc10_.name;
         }
         return "无";
      }
   }
}

