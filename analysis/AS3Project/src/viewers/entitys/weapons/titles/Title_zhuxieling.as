package viewers.entitys.weapons.titles
{
   import com.game.engine.animation.IAnimatable;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import viewers.entitys.man.RoleEntity;
   
   public class Title_zhuxieling implements IAnimatable
   {
      
      private var player:RoleEntity;
      
      private var _playerLastPosX:Number;
      
      private var _playrMoveAdd:Number;
      
      private var param:Object;
      
      private var userVo:UserVO;
      
      public function Title_zhuxieling(param1:UserVO, param2:Object)
      {
         super();
         this.userVo = param1;
         this.param = param2;
         if(!player)
         {
            this.player = BattleModelManager.getIns().getPlayerByEntityId(this.userVo.entitieId) as RoleEntity;
         }
         this._playrMoveAdd = 0;
         this._playerLastPosX = this.player.position.x;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         if(param && param.do1Second)
         {
            if(param.hasOwnProperty("currTime") == false)
            {
               param.currTime = 0;
            }
            param.currTime += param1;
            _playrMoveAdd += Math.abs(this.player.position.x - this._playerLastPosX);
            if(param.currTime >= param.do1Second)
            {
               param.currTime -= param.do1Second;
               _loc2_ = this.param.trigger || [];
               if(_loc2_.length > 0)
               {
                  _loc3_ = _loc2_[0];
                  if(_playrMoveAdd >= _loc3_.distance)
                  {
                     this._playerLastPosX = this.player.position.x;
                     _playrMoveAdd = 0;
                     _loc2_.shift();
                     _loc2_.push(_loc3_);
                     doTrigger(_loc3_);
                  }
               }
            }
         }
      }
      
      private function doTrigger(param1:Object) : void
      {
         EventManager.emit("evt_title_releaseSkill",{
            "eid":userVo.entitieId,
            "skillId":param1.skillId
         });
      }
      
      public function destroy() : void
      {
         this.param = null;
         this.userVo = null;
         this.player = null;
      }
   }
}

