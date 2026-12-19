package viewers.entitys.man.pets
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.dynamics.InteractionFilter;
   import nape.geom.Vec2;
   import nape.phys.BodyList;
   import utils.Physics;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.Skill2001330_aoyi;
   
   public class P2011330 extends PetEntity
   {
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2011330()
      {
         super();
      }
      
      private function tttt() : void
      {
         this.setDirection(-1);
         this.toAttack(756);
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         if(this._armature)
         {
            this._armature.addEventListener("animationFrameEvent",this.onFrame);
         }
      }
      
      protected function onFrame(param1:FrameEvent) : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:InteractionFilter = null;
         var _loc2_:BodyList = null;
         if(param1.frameLabel == "teleport")
         {
            if(this.body)
            {
               _loc4_ = devLocal_getTargetPos();
               _loc4_.y = _loc4_.y - 280;
               if(_loc4_.y < 100)
               {
                  _loc4_.y = 100;
               }
               _loc3_ = new InteractionFilter(1,0x0800 | 0x0100 | 0x0400);
               _loc2_ = Physics.Ins.space.bodiesUnderPoint(new Vec2(_loc4_.x,_loc4_.y),_loc3_);
               SimpleTextLog.getIns().log2("bl=",_loc2_.length);
               if(_loc2_.length > 0)
               {
                  _loc4_ = devLocal_getTargetPos();
                  _loc4_.y = _loc4_.y - 60;
               }
               this.body.position = new Vec2(_loc4_.x,_loc4_.y);
            }
         }
      }
      
      override protected function aoyiSkill() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         super.aoyiSkill();
         if(!_aoyiSkill)
         {
            _aoyiSkill = skillConfigVo;
         }
         var _loc1_:int = 9;
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = new Vector2D(-350 + Math.random() * -60 + _loc3_ * 100,-Math.random() * 150);
            GameFrame.juggler.delayCall(addAoyiSkill1,(3 + _loc3_) * 33,_loc2_,this.direction * 1);
            _loc3_++;
         }
      }
      
      private function addAoyiSkill1(param1:Vector2D, param2:int) : void
      {
         var _loc3_:SkillEntity = null;
         if(isDie || deleted)
         {
            return;
         }
         _aoyiSkill = manConfigVo.skills[ActionState.getName(756)];
         _aoyiSkill.assetLink = ["effect4_1"];
         _aoyiSkill.shootSpeedX = 0;
         _aoyiSkill.shootSpeedY = -100;
         _aoyiSkill.shootThrough = 1;
         _aoyiSkill.shootTime = 800;
         _aoyiSkill.arrow = 1;
         _aoyiSkill.x = 0;
         _aoyiSkill.y = 0;
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState != 756)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _aoyiSkill.clone();
         var _loc5_:Vector2D = this.position.clone().add(param1);
         _loc3_ = addSKillEntity(_loc4_.assetLink[0],_loc4_,_loc5_,true,this.userVo.campId,1,2,2,-1,Skill2001330_aoyi,1);
      }
      
      private function devLocal_getTargetPos() : Vector2D
      {
         var _loc4_:PlayerEntity = null;
         var _loc6_:int = 0;
         var _loc1_:PlayerEntity = null;
         var _loc5_:Point = null;
         var _loc7_:Vector2D = this.position.clone();
         var _loc2_:Rectangle = new Rectangle(0,0,940,590);
         if(!_loc4_)
         {
            _loc4_ = this.userVo.getHatredEntity();
         }
         var _loc3_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[]);
         if(_loc3_.length > 0)
         {
            _loc4_ = _loc3_[_loc3_.length - 1];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc1_ = PlayerEntity(_loc3_[_loc6_]);
               if(_loc1_)
               {
                  _loc5_ = _loc1_.display.localToGlobal(new Point());
                  if(_loc2_.containsPoint(_loc5_))
                  {
                     _loc4_ = _loc1_;
                     break;
                  }
               }
               _loc6_++;
            }
         }
         if(_loc4_)
         {
            _loc7_ = _loc4_.position.clone();
         }
         return _loc7_;
      }
   }
}

