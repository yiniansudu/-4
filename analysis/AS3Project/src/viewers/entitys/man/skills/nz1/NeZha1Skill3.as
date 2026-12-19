package viewers.entitys.man.skills.nz1
{
   import dragonBones.Armature;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class NeZha1Skill3
   {
      
      private var man:RoleEntity;
      
      private var target:Entity;
      
      private var ars:Array = [];
      
      private var w:int;
      
      private var h:int;
      
      private var offset:Point;
      
      private var par:Sprite;
      
      private var skc:SkillConfigVO;
      
      private var persAng:Number;
      
      private var skills:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var deleted:Boolean;
      
      private var dir:int;
      
      public function NeZha1Skill3(param1:RoleEntity, param2:SkillConfigVO, param3:Point, param4:int, param5:int, param6:Number)
      {
         super();
         this.persAng = param6;
         this.skc = param2;
         this.offset = param3;
         this.man = param1;
         var _loc8_:int = 1;
         var _loc7_:Number = 2 * 3.141592653589793 / _loc8_;
         this.w = param4 / 2;
         this.h = param5 / 2;
      }
      
      public function addSkillEntity(param1:SkillEntity, param2:int) : void
      {
         this.dir = param2;
         par = this.man.display.getChildAt(0) as Sprite;
         var _loc3_:Number = 4.71238898038469;
         var _loc5_:Armature = man.getSkillArmatureAlone("effect3_1");
         _loc5_.animation.gotoAndPlay("effect3_1");
         par.addChild(_loc5_.display as Sprite);
         this.ars.push({
            "ar":_loc5_,
            "ang":_loc3_,
            "layer":0
         });
         var _loc6_:Number = w * Math.cos(_loc3_) + this.offset.x;
         var _loc4_:Number = h * Math.sin(_loc3_) + this.offset.y;
         _loc5_.display.x = _loc6_;
         _loc5_.display.y = _loc4_;
         param1.display.visible = false;
         this.skills.push(param1);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Armature = null;
         var _loc2_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc5_:Boolean = false;
         if(deleted)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < ars.length)
         {
            if(ars[_loc7_])
            {
               _loc4_ = ars[_loc7_].ar;
               _loc2_ = Number(ars[_loc7_].ang);
               _loc6_ = w * Math.cos(_loc2_) + this.offset.x;
               _loc3_ = h * Math.sin(_loc2_) + this.offset.y;
               _loc4_.advanceTime(param1 / 1000);
               _loc4_.display.x = _loc6_;
               _loc4_.display.y = _loc3_;
               _loc5_ = false;
               if(dir >= 1 && _loc2_ > 3.141592653589793 && _loc2_ < 3.141592653589793 * 2)
               {
                  _loc5_ = true;
               }
               else if(dir < 0 && _loc2_ < 0 && _loc2_ >= -3.141592653589793)
               {
                  _loc5_ = true;
               }
               if(_loc5_)
               {
                  if(ars[_loc7_].layer != -1 || par.getChildIndex(_loc4_.display as Sprite) != 0)
                  {
                     ars[_loc7_].layer = -1;
                     par.addChildAt(_loc4_.display as Sprite,0);
                  }
               }
               else if(ars[_loc7_].layer != 1 || par.getChildIndex(_loc4_.display as Sprite) != par.numChildren - 1)
               {
                  ars[_loc7_].layer = 1;
                  par.addChild(_loc4_.display as Sprite);
               }
               _loc2_ += persAng * (param1 / 1000) * this.dir;
               if(this.dir >= 1 && _loc2_ >= 2 * 3.141592653589793)
               {
                  _loc2_ -= 2 * 3.141592653589793;
               }
               else if(this.dir < 0 && _loc2_ <= -2 * 3.141592653589793)
               {
                  _loc2_ += 2 * 3.141592653589793;
               }
               ars[_loc7_].ang = _loc2_;
               if(skills[_loc7_] && skills[_loc7_].body)
               {
                  skills[_loc7_].body.position.setxy(man.position.x + _loc6_,man.position.y + _loc3_);
               }
               if(skills[_loc7_].deleted)
               {
                  this.destroy();
                  break;
               }
            }
            _loc7_++;
         }
      }
      
      private function checkTarget() : void
      {
         target = BattleModelManager.getIns().getManInNearViewBossFrist(this.man,[]);
      }
      
      public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Armature = null;
         if(this.deleted)
         {
            return;
         }
         this.deleted = true;
         _loc2_ = 0;
         while(_loc2_ < skills.length)
         {
            skills[_loc2_].destory();
            skills[_loc2_] = null;
            _loc2_++;
         }
         skills.length = 0;
         _loc3_ = 0;
         while(_loc3_ < ars.length)
         {
            if(ars[_loc3_])
            {
               _loc1_ = ars[_loc3_].ar;
               _loc1_.dispose();
               par.removeChild(_loc1_.display as Sprite);
            }
            _loc3_++;
         }
         ars.length = 0;
      }
   }
}

