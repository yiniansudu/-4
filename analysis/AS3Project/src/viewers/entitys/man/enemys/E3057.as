package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3057 extends MonsterEntity
   {
      
      private var _eff1:Boolean;
      
      private var _eff2:Boolean;
      
      private var mc:MovieClip;
      
      private var _skill1:*;
      
      public function E3057()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 71)
         {
            if(_nowAnimation.currentFrame >= 36)
            {
               addEff1();
            }
         }
         else if(_actionState == 72)
         {
            if(_nowAnimation.currentFrame >= 49)
            {
               addEff2();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addEff2() : void
      {
         var _loc3_:int = 0;
         var _loc6_:ResourceVO = null;
         var _loc5_:String = null;
         var _loc2_:Class = null;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc7_:Vector2D = this.position.clone();
         var _loc4_:SkillConfigVO = _skillConfigVo;
         var _loc1_:SkillEntity = addSKillEntity("effect2_1",_loc4_,_loc7_,false,0,1,2,2,1000);
         if(_nowAnimation)
         {
            _loc3_ = _manConfigVo.resourcesId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc3_);
            _loc5_ = _loc6_.getManNormalURL();
            if(!mc)
            {
               _loc2_ = AssetManager.getIns().getClass(_loc5_,"mc_effect2_1");
               mc = new _loc2_();
            }
            _loc1_.nowAnimation.addChild(mc);
         }
         BattleMap.Ins.swapManLayerChild();
      }
      
      private function addEff1() : void
      {
         var _loc2_:int = 0;
         if(_eff1)
         {
            return;
         }
         _eff1 = true;
         var _loc1_:Array = [{
            "x":80,
            "y":-56,
            "sx":100,
            "sy":0
         },{
            "x":85,
            "y":-126,
            "sx":100,
            "sy":-40
         },{
            "x":87,
            "y":-38,
            "sx":100,
            "sy":40
         },{
            "x":110,
            "y":-67,
            "sx":100,
            "sy":0
         },{
            "x":102,
            "y":-47,
            "sx":100,
            "sy":20
         }];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addEffect1_1,_loc2_ * 33 * 3,_loc1_[_loc2_]);
            _loc2_++;
         }
      }
      
      private function addEffect1_1(param1:Object) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(!_skill1)
         {
            _skill1 = _skillConfigVo.subs[0];
         }
         var _loc2_:SkillConfigVO = _skill1;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += param1.x * this.direction;
         _loc3_.y += param1.y;
         _loc2_.shootThrough = 1;
         _loc2_.shootSpeedY = param1.sy;
         _loc2_.arrow = 1;
         addSKillEntity("effect1_1",_loc2_,_loc3_,true,userVo.campId,1,2,2,1000);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         _eff1 = false;
         _eff2 = false;
      }
   }
}

