package viewers.entitys.horses
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class KMLEntity extends HorseEntity
   {
      
      private var _targetDir:int;
      
      private var _targetPos:Vector2D;
      
      private var _eff3:Boolean;
      
      public function KMLEntity()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 72)
         {
            if(_nowAnimation)
            {
               if(_nowAnimation.currentFrame >= 15)
               {
                  this.bodyPosition.setxy(_targetPos.x,_targetPos.y - 60);
                  this.updateDirection(_targetDir);
               }
            }
         }
         else if(_actionState == 73)
         {
            if(_nowAnimation)
            {
               if(_nowAnimation.currentFrame >= 16)
               {
                  addEff3();
                  _eff3 = true;
               }
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         var _loc1_:Entity = BattleModelManager.getIns().getManInFarView(this,[3082],true);
         _targetPos = this.position.clone();
         _targetDir = -this.direction;
         if(_loc1_)
         {
            _targetDir = _loc1_.direction;
            _targetPos = _loc1_.position.clone();
            if(_targetPos.x > this.position.x)
            {
               this.updateDirection(1);
            }
            else if(_targetPos.x < this.position.x)
            {
               this.updateDirection(-1);
            }
            _targetPos.x -= _loc1_.direction * 100;
         }
         if(_targetPos.x <= BattleModelManager.getIns().viewPort.x + 50)
         {
            _targetPos.x = BattleModelManager.getIns().viewPort.x + 50;
         }
         else if(_targetPos.x >= BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50)
         {
            _targetPos.x = BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50;
         }
      }
      
      override protected function skill3() : void
      {
         _eff3 = false;
         super.skill3();
      }
      
      private function addEff3() : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:int = 0;
         if(_eff3)
         {
            return;
         }
         var _loc1_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         var _loc2_:int = int(_loc1_.length);
         if(_loc2_ > 3)
         {
            _loc2_ = 3;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = Entity(_loc1_[_loc3_]).position.clone();
            addSKillEntity("effect3_1",_skillConfigVo,_loc4_,false,this.userVo.campId);
            _loc3_++;
         }
      }
   }
}

