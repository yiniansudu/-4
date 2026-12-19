package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Material;
   import viewers.component.AnimationMovieclip;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3656_4;
   
   public class E3656 extends MonsterEntity
   {
      
      private var mc_dead1:MovieClip;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _nowEffect:AnimationMovieclip;
      
      public function E3656()
      {
         super();
      }
      
      override public function toDie() : void
      {
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         var _loc3_:String = _loc4_.getManNormalURL();
         var _loc1_:Class = AssetManager.getIns().getClass(_loc3_,"mc_dead1");
         mc_dead1 = new _loc1_();
         mc_dead1.scaleX = this.direction;
         mc_dead1.mouseChildren = mc_dead1.mouseEnabled = false;
         mc_dead1.cacheAsBitmap = true;
         mc_dead1.gotoAndPlay(1);
         mc_dead1.addEventListener("enterFrame",this.mcEnterFrame);
         Sprite(this._display.getChildAt(0)).addChildAt(mc_dead1,0);
         _loc1_ = AssetManager.getIns().getClass(_loc3_,"mc_dead_eff1");
         _nowEffect = new AnimationMovieclip(_loc1_,false);
         BattleMap.Ins.addChild1(_nowEffect);
         _nowEffect.x = this.position.x;
         _nowEffect.y = this.position.y;
         super.toDie();
      }
      
      protected function mcEnterFrame(param1:Event) : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 100 && mc_dead1)
         {
            mc_dead1.gotoAndStop(this._nowAnimation.currentFrame);
            if(mc_dead1.currentFrame >= mc_dead1.totalFrames)
            {
               mc_dead1.removeEventListener("enterFrame",this.mcEnterFrame);
               super.checkZhaoHuan(this.dieSkillConfigVo);
               this.destory();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(this.dieSkillConfigVo && param1.id == this.dieSkillConfigVo.id)
         {
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = this.skillConfigVo;
         }
         var _loc1_:SkillConfigVO = this._skillConfigVo4.clone();
         _loc1_.assetLink = ["effect4_1"];
         _loc1_.shootSpeedX = 100;
         _loc1_.shootSpeedY = -200;
         _loc1_.y = -50;
         _loc1_.x = 30;
         _loc1_.gravity = 1;
         _loc1_.shootTime = 10000;
         GameFrame.juggler.delayCall(addskill4_1,924,_loc1_,_loc1_.shootSpeedX,_loc1_.shootSpeedY,1);
         GameFrame.juggler.delayCall(addskill4_1,924,_loc1_,_loc1_.shootSpeedX,_loc1_.shootSpeedY,-1);
      }
      
      private function addskill4_1(param1:SkillConfigVO, param2:Number, param3:Number, param4:int) : void
      {
         var _loc6_:Vector2D = this.position.clone();
         var _loc5_:SkillEntity = this.addSKillEntity(param1.assetLink[0],param1,_loc6_,true,this.userVo.campId,1,2,2,-1,Skill3656_4,param4);
         _loc5_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc5_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         _loc5_.body.shapes.at(0).material = Material.ice();
         _loc5_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
      }
      
      override public function createMyBuff() : void
      {
         if(this.skillConfigVo == this._skillConfigVo4)
         {
            GameFrame.juggler.delayCall(super.createMyBuff,330);
            return;
         }
         super.createMyBuff();
      }
   }
}

