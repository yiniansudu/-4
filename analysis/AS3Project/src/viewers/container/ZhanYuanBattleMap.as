package viewers.container
{
   import models.configs.LevelConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.RoleEntity;
   
   public class ZhanYuanBattleMap extends XingTianBattleMap
   {
      
      public function ZhanYuanBattleMap()
      {
         super();
      }
      
      override protected function createPlayerByUerVO(param1:UserVO, param2:Boolean) : RoleEntity
      {
         var _loc5_:int = 0;
         var _loc4_:UserVO = null;
         var _loc3_:LevelConfigVO = this._levInfo;
         if(_loc3_.closeSkill && _loc3_.closeSkill.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.closeSkill.length)
            {
               _loc4_ = param1;
               if(_loc4_ && int(_loc3_.closeSkill[_loc5_]) == 1)
               {
                  _loc4_.configVo.skills["effect" + (_loc5_ + 1)].closed = true;
                  if(_loc4_.children)
                  {
                     _loc4_.children.configVo.skills["effect" + (_loc5_ + 1)].closed = true;
                  }
               }
               _loc5_++;
            }
         }
         return super.createPlayerByUerVO(param1,param2);
      }
   }
}

