package viewers.entitys.horses.skills
{
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class YueTu2Skill3
   {
      
      private var man:RoleEntity;
      
      private var target:Entity;
      
      private var ars:Array = [];
      
      private var w:int;
      
      private var h:int;
      
      private var offset:Point;
      
      private var par:Sprite;
      
      private var skc:SkillConfigVO;
      
      public function YueTu2Skill3(param1:RoleEntity, param2:Point, param3:SkillConfigVO)
      {
         var _loc10_:int = 0;
         var _loc7_:Armature = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         super();
         this.skc = param3;
         this.offset = param2;
         this.man = param1;
         var _loc8_:int = 5;
         var _loc5_:Number = 1.2566370614359172;
         w = 200;
         h = 25;
         var _loc4_:Number = 0;
         par = this.man.display.getChildAt(0) as Sprite;
         _loc10_ = 0;
         while(_loc10_ < _loc8_)
         {
            _loc7_ = param1.getSkillArmatureAlone("effect3_1");
            par.addChild(_loc7_.display as Sprite);
            this.ars.push({
               "ar":_loc7_,
               "ang":_loc4_,
               "layer":0
            });
            _loc9_ = w * Math.cos(_loc4_) + this.offset.x;
            _loc6_ = h * Math.sin(_loc4_) + this.offset.y;
            _loc7_.display.x = _loc9_;
            _loc7_.display.y = _loc6_;
            _loc4_ -= _loc5_;
            _loc10_++;
         }
         advanceTime(0);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc5_:Armature = null;
         var _loc2_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Vector2D = null;
         _loc7_ = 0;
         while(_loc7_ < ars.length)
         {
            if(ars[_loc7_])
            {
               _loc5_ = ars[_loc7_].ar;
               _loc2_ = Number(ars[_loc7_].ang);
               _loc6_ = w * Math.cos(_loc2_) + this.offset.x;
               _loc3_ = h * Math.sin(_loc2_) + this.offset.y;
               _loc5_.display.x = _loc6_;
               _loc5_.display.y = _loc3_;
               if(_loc2_ < 0 && _loc2_ >= -3.141592653589793)
               {
                  if(ars[_loc7_].layer != -1 || par.getChildIndex(_loc5_.display as Sprite) != 0)
                  {
                     ars[_loc7_].layer = -1;
                     par.addChildAt(_loc5_.display as Sprite,0);
                  }
               }
               else if(ars[_loc7_].layer != 1 || par.getChildIndex(_loc5_.display as Sprite) != par.numChildren - 1)
               {
                  ars[_loc7_].layer = 1;
                  par.addChild(_loc5_.display as Sprite);
               }
               _loc2_ -= 2.0943951023931953 * (param1 / 1000);
               if(_loc2_ <= -2 * 3.141592653589793)
               {
                  _loc2_ += 2 * 3.141592653589793;
               }
               ars[_loc7_].ang = _loc2_;
               if(_loc2_ <= -4.71238898038469)
               {
                  checkTarget();
                  if(target)
                  {
                     _loc4_ = this.man.position.clone();
                     _loc4_.x = _loc4_.x + _loc5_.display.x;
                     _loc4_.y += _loc5_.display.y;
                     this.man.releaseSkc(skc,true,_loc4_);
                     ars[_loc7_] = null;
                     _loc5_.dispose();
                     par.removeChild(_loc5_.display as Sprite);
                  }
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
         var _loc1_:Armature = null;
         _loc2_ = 0;
         while(_loc2_ < ars.length)
         {
            if(ars[_loc2_])
            {
               _loc1_ = ars[_loc2_].ar;
               _loc1_.dispose();
               par.removeChild(_loc1_.display as Sprite);
            }
            _loc2_++;
         }
      }
   }
}

