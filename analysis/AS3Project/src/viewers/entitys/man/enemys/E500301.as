package viewers.entitys.man.enemys
{
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import models.ai.acs.AIBasic;
   import models.ai.acs.WalkToAI;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E500301 extends MonsterEntity
   {
      
      private var _isComplete:Boolean;
      
      private var _hasAtt:Boolean;
      
      private var url:String;
      
      private var flyMc:MovieClip;
      
      private var _hasTarget:Boolean;
      
      public function E500301()
      {
         super();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         var _loc1_:int = _manConfigVo.resourcesId;
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc1_);
         url = _loc2_.getManNormalURL();
         gogogo();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:WalkToAI = null;
         super.advanceTime(param1);
         if(this.direction == 1 && this.position.x >= 1300)
         {
            _isComplete = true;
            gogogo();
         }
         else if(this.direction == -1 && this.position.x <= -100)
         {
            _isComplete = true;
            gogogo();
         }
         if(this._AI && _actionState != 71)
         {
            _loc2_ = this._AI as WalkToAI;
            if(_loc2_ && !_loc2_.isComplete && this.body && int(body.velocity.x) == 0)
            {
               _loc2_.ReVel();
            }
         }
         if(_actionState == 71)
         {
            if(_hasAtt == false && this.nowAnimation.currentFrame > 7 && _hasTarget && _isComplete == false)
            {
               _hasAtt = true;
               BattleMap.Ins.removeDrop(BattleModelManager.getIns().removeDropNear(this.position,this.direction));
            }
         }
      }
      
      override protected function onDie() : void
      {
         var _loc2_:Class = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:Number = NaN;
         super.onDie();
         if(isKillBySelf == false)
         {
            _loc2_ = AssetManager.getIns().getClass(url,"mc_dead");
            flyMc = new _loc2_();
            flyMc.x = this.position.x;
            flyMc.y = this.position.y;
            flyMc.scaleX = this.direction;
            _loc4_ = 1300;
            if(this.direction == -1)
            {
               _loc4_ = -100;
            }
            _loc3_ = -50;
            _loc1_ = Math.abs((this.position.x - _loc4_) / 300);
            TweenMax.to(flyMc,_loc1_,{
               "x":_loc4_,
               "y":_loc3_,
               "onComplete":onFlyC
            });
            this.display.parent.addChild(flyMc);
         }
      }
      
      private function onFlyC() : void
      {
         if(flyMc && flyMc.parent && flyMc.parent.contains(flyMc))
         {
            flyMc.stop();
            flyMc.parent.removeChild(flyMc);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         param1 = 71;
         super.toAttack(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:int = 0;
         super.setPhysicsBody(param1);
         _loc2_ = 0;
         while(_loc2_ < this.body.shapes.length)
         {
            this.body.shapes.at(_loc2_).filter.collisionMask = 0;
            _loc2_++;
         }
         gogogo();
      }
      
      private function gogogo() : void
      {
         if(this.isReadyCanAI == false || !this.body)
         {
            return;
         }
         _hasAtt = false;
         _hasTarget = false;
         if(this.position.x >= 1100)
         {
            this.setDirection(-1);
         }
         else
         {
            this.setDirection(1);
         }
         var _loc1_:Vector2D = BattleModelManager.getIns().getItemNear(this.position,this.direction);
         if(!_loc1_)
         {
            if(this.direction == 1)
            {
               _loc1_ = new Vector2D(1300,this.position.y);
            }
            else
            {
               _loc1_ = new Vector2D(-100,this.position.y);
            }
         }
         else
         {
            _loc1_.x -= this.direction * 90;
            _hasTarget = true;
         }
         this.walkTo(_loc1_.x,_loc1_.y);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:Vector2D = null;
         if(_actionState == 71)
         {
            if(_isComplete == false)
            {
               if(this.direction == 1)
               {
                  _loc1_ = new Vector2D(1300,this.position.y);
               }
               else
               {
                  _loc1_ = new Vector2D(-100,this.position.y);
               }
               this.walkTo(_loc1_.x,_loc1_.y);
            }
            else
            {
               gogogo();
            }
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function stopAI(param1:AIBasic, param2:Boolean = false) : void
      {
         if(param1 is WalkToAI)
         {
            if(this.direction == -1 && this.position.x < 0)
            {
               this.bodyPosition.x = -100;
               _isComplete = true;
            }
            else if(this.direction == 1 && this.position.x > 1200)
            {
               _isComplete = true;
               this.bodyPosition.x = 1300;
            }
            else
            {
               _isComplete = false;
            }
            toAttack(71);
         }
         super.stopAI(param1);
      }
   }
}

