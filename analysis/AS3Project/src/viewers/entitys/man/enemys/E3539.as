package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.vo.SkillConfigVO;
   import modules.skywars.SWManEntity;
   import modules.skywars.SWSKillEntity;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.entitys.man.SkillEntity;
   
   public class E3539 extends SWManEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3539()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addmceff1,627);
      }
      
      private function addmceff1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         getRes();
         var _loc2_:Class = AssetManager.getIns().getClass(_normalUrl,"mc_effect1_1");
         var _loc1_:AnimationMovieclip = new AnimationMovieclip(_loc2_,false);
         _loc1_.addEventListener("complete",onmcc);
         _loc1_.scaleX = this.direction;
         _loc1_.x = this.position.x + _skillConfigVo1.x;
         _loc1_.y = this.position.y + _skillConfigVo1.y;
         BattleMap.Ins.manContainer.addChild(_loc1_);
      }
      
      protected function onmcc(param1:Event) : void
      {
         var _loc2_:AnimationMovieclip = param1.currentTarget as AnimationMovieclip;
         _loc2_.removeEventListener("complete",onmcc);
         addSKillEntity(_skillConfigVo1.assetLink[0],_skillConfigVo1,new Vector2D(_loc2_.x,_loc2_.y),true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeff2,1089);
      }
      
      private function addeff2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector2D = null;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 72)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = new Vector2D(940 - _loc2_ * 160,590 - 90);
            GameFrame.juggler.delayCall(addeff2_1,_loc2_ * 500 + _loc2_ * 200,_loc1_);
            _loc2_++;
         }
      }
      
      private function addeff2_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo2.assetLink[0],_skillConfigVo2,param1,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         var _loc1_:Vector2D = new Vector2D(1,0);
         _loc1_.angle = -1.5707963267948966;
         GameFrame.juggler.delayCall(addEff4,660,_loc1_);
         _loc1_ = new Vector2D(1,0);
         _loc1_.angle = -1.2566370614359172;
         GameFrame.juggler.delayCall(addEff4,1650,_loc1_);
      }
      
      private function addEff4(param1:Vector2D) : void
      {
         var _loc6_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc5_:Vector2D = null;
         var _loc2_:SkillEntity = null;
         var _loc4_:SWSKillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 74)
         {
            return;
         }
         _loc6_ = 0;
         while(_loc6_ < 10)
         {
            _loc3_ = skillConfigVo.clone();
            _loc5_ = this.position.clone();
            _loc3_.shootSpeedY = _loc3_.shootSpeedX * param1.y;
            _loc3_.shootSpeedX = Math.abs(_loc3_.shootSpeedX * param1.x);
            _loc2_ = addSKillEntity("effect4_1",_loc3_,_loc5_,true,userVo.campId,1,2,2,1000);
            _loc4_ = new SWSKillEntity(null,null,null,null,null,null,null,null,null);
            _loc4_.addSkillParent(_loc2_);
            _loc2_.body.shapes.at(0).sensorEnabled = true;
            _loc2_.body.shapes.at(0).filter.sensorGroup = 1048576;
            _loc2_.body.shapes.at(0).filter.sensorMask = 1 | 0x0800 | 0x080000;
            _loc2_.body.userData.data.gameObject = _loc4_;
            BattleMap.Ins.swapManLayerChild();
            param1.angle += 3.141592653589793 / 10;
            _loc6_++;
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
   }
}

