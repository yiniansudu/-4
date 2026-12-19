package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Material;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill3656_4;
   import viewers.entitys.man.enemys.skills.Skill3656_5;
   
   public class E3659 extends MonsterEntity
   {
      
      private var mc_dead1:MovieClip;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _childs:Array = [];
      
      private var _pos:Vector2D;
      
      public function E3659()
      {
         super();
      }
      
      override public function toDie() : void
      {
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         var _loc3_:String = _loc4_.getManNormalURL();
         var _loc1_:Class = AssetManager.getIns().getClass(_loc3_,"mc_dead2");
         mc_dead1 = new _loc1_();
         mc_dead1.scaleX = this.direction;
         mc_dead1.mouseChildren = mc_dead1.mouseEnabled = false;
         mc_dead1.cacheAsBitmap = true;
         mc_dead1.gotoAndPlay(1);
         mc_dead1.addEventListener("enterFrame",this.mcEnterFrame);
         Sprite(this._display.getChildAt(0)).addChildAt(mc_dead1,0);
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
               this.destory();
            }
         }
         super.advanceTime(param1);
      }
      
      override protected function hide(param1:Number) : void
      {
         _tweeHide = TweenMax.to(_display,0.1,{
            "alpha":0,
            "onComplete":destory,
            "delay":0.7333333333333333
         });
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      private function checkZhaoHuan5(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(_childs.length >= 10)
         {
            return;
         }
         this._pos = param1;
         super.checkZhaoHuan(this._skillConfigVo5);
      }
      
      override public function addSon(param1:Entity) : void
      {
         _childs.push(param1);
         super.addSon(param1);
         param1.setLayerIndex(this.layerIndex - 3);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function skill5() : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:E3658 = null;
         super.skill5();
         var _loc1_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_] as E3658;
            if(_loc3_ && _loc3_.isDie == false && this.body)
            {
               _loc2_ = true;
               _loc3_.ReleaseSkill5();
               if(_loc3_.body)
               {
                  _loc3_.body.position.x = this.body.position.x;
               }
               if(this._skillConfigVo5)
               {
                  GameFrame.juggler.delayCall(addskill5_1,825,1,60);
                  GameFrame.juggler.delayCall(addskill5_1,825,1,120);
                  GameFrame.juggler.delayCall(addskill5_1,825,-1,60);
                  GameFrame.juggler.delayCall(addskill5_1,825,-1,120);
               }
               break;
            }
            _loc4_++;
         }
         if(!_loc2_)
         {
            this.toIdle();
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
         GameFrame.juggler.delayCall(addskill4_1,330,_loc1_,_loc1_.shootSpeedX,_loc1_.shootSpeedY,1);
         GameFrame.juggler.delayCall(addskill4_1,330,_loc1_,_loc1_.shootSpeedX,_loc1_.shootSpeedY,-1);
      }
      
      private function addskill4_1(param1:SkillConfigVO, param2:Number, param3:Number, param4:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc6_:Vector2D = this.position.clone();
         var _loc5_:SkillEntity = this.addSKillEntity(param1.assetLink[0],param1,_loc6_,true,this.userVo.campId,1,2,2,-1,Skill3656_4,param4);
         _loc5_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc5_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         if(this._pos)
         {
            param1.x = this._pos.x;
            param1.y = this._pos.y;
         }
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
      }
      
      protected function addskill5_1(param1:int, param2:int) : void
      {
         var _loc7_:int = 0;
         if(isDie || deleted)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < _childs.length)
         {
            if(_childs[_loc7_].isDie || _childs[_loc7_].deleted)
            {
               _childs.splice(_loc7_,1);
               break;
            }
            _loc7_++;
         }
         if(_childs.length >= 10)
         {
            return;
         }
         var _loc5_:SkillConfigVO = _skillConfigVo5.clone();
         _loc5_.assetLink = ["effect5_1"];
         _loc5_.shootSpeedX = param2;
         _loc5_.shootSpeedY = -100;
         _loc5_.summonMonster = 0;
         _loc5_.y = -100;
         _loc5_.x = 0;
         _loc5_.gravity = 1;
         _loc5_.arrow = 1;
         _loc5_.shootTime = 10000;
         if(param1 == 0)
         {
            _loc5_.shootSpeedX = 0;
         }
         _loc5_.sub = this._skillConfigVo5;
         var _loc6_:Vector2D = this.position.clone();
         var _loc3_:SkillEntity = this.addSKillEntity(_loc5_.assetLink[0],_loc5_,_loc6_,true,this.userVo.campId,1,2,2,-1,Skill3656_5,param1);
         _loc3_.body.shapes.at(0).filter.collisionGroup = 1;
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         _loc3_.body.shapes.at(0).material = Material.ice();
         _loc3_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         var _loc4_:Skill3656_5 = _loc3_ as Skill3656_5;
         if(_loc4_)
         {
            _loc4_.callBack = this.checkZhaoHuan5;
         }
      }
   }
}

