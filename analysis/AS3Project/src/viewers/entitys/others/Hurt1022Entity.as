package viewers.entitys.others
{
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class Hurt1022Entity extends HurtEntity
   {
      
      private var _in:Boolean;
      
      private var _timer:Timer;
      
      private var _mcCdOk:MovieClip;
      
      public function Hurt1022Entity()
      {
         super();
      }
      
      override protected function buildIdle() : void
      {
         super.buildIdle();
         var _loc1_:Class = AssetManager.getIns().getAsset(_normalUrl).loaderInfo.applicationDomain.getDefinition("mc_cdok") as Class;
         _mcCdOk = new _loc1_();
         cdOK();
         _timer = new Timer(cdOK,skillConfigVo.cd,0);
         _timer.start();
         BattleModelManager.getIns().removeFromCamp(this.Id);
      }
      
      override public function attack(param1:int = 41) : void
      {
         var _loc6_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Object = null;
         if(_in == false || skillConfigVo.nowCD > 0)
         {
            return;
         }
         param1 = 41;
         super.attack(param1);
         var _loc7_:Number = skillConfigVo.shootSpeedY / 2;
         var _loc3_:Array = [{
            "x":-17,
            "y":9,
            "sx":-_loc7_
         },{
            "x":17,
            "y":9,
            "sx":_loc7_
         }];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = skillConfigVo.clone();
            _loc5_ = this.position.clone();
            _loc2_ = _loc3_[_loc6_];
            _loc5_.x += _loc2_.x * this.direction;
            _loc5_.y += _loc2_.y;
            _loc4_.shootSpeedX = _loc2_.sx;
            addSKillEntity("attack",_loc4_,_loc5_,true,2,1,2,2,1000);
            BattleMap.Ins.swapManLayerChild();
            _loc6_++;
         }
         if(skillConfigVo)
         {
            skillConfigVo.nowCD = skillConfigVo.cd;
         }
      }
      
      private function cdOK() : void
      {
         if(_mcCdOk && _in && skillConfigVo)
         {
            _mcCdOk.gotoAndPlay(1);
            if(_nowAnimation)
            {
               _nowAnimation.addChild(_mcCdOk);
            }
         }
         if(skillConfigVo)
         {
            skillConfigVo.nowCD = 0;
            attack();
         }
      }
      
      override public function trigger(param1:Entity) : void
      {
         _in = true;
         super.trigger(param1);
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         _in = false;
         super.outTrigger(param1);
      }
      
      override public function destory() : void
      {
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = null;
         super.destory();
      }
   }
}

