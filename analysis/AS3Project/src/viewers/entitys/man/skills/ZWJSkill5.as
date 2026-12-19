package viewers.entitys.man.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class ZWJSkill5 implements IAnimatable
   {
      
      private var _sk:SkillEntity;
      
      private var ros:Vector.<Number>;
      
      private var stopTs:Vector.<Texture>;
      
      private var flyTs:Vector.<Texture>;
      
      private var pos:Vector.<Vector2D>;
      
      private var _isAddStatic:Boolean;
      
      private var _statics:Array = [];
      
      private var _isReady:Boolean;
      
      public function ZWJSkill5(param1:SkillEntity)
      {
         super();
         this._sk = param1;
         param1.updateDirection(1);
      }
      
      public function get sk() : SkillEntity
      {
         return _sk;
      }
      
      public function get isReady() : Boolean
      {
         return _isReady;
      }
      
      public function addShootPoins(param1:Vector.<Vector2D>, param2:Vector.<Number>, param3:Vector.<Texture>, param4:Vector.<Texture>) : void
      {
         this.flyTs = param4;
         this.stopTs = param3;
         this.ros = param2;
         this.pos = param1;
      }
      
      public function toAttack(param1:Entity) : void
      {
         var _loc10_:int = 0;
         var _loc3_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc12_:int = 0;
         var _loc8_:SkillConfigVO = null;
         var _loc11_:Number = NaN;
         var _loc4_:Vector2D = null;
         var _loc5_:SkillEntity = null;
         if(_isAddStatic == false)
         {
            return;
         }
         _loc10_ = 0;
         while(_loc10_ < _statics.length)
         {
            BitmapSprite(_statics[_loc10_]).destroy();
            _loc10_++;
         }
         _statics = [];
         var _loc2_:Vector2D = _sk.position.clone();
         var _loc6_:SkillConfigVO = this._sk.skillConfigVo.subs[0];
         var _loc9_:Vector2D = new Vector2D();
         if(param1 && param1.nowAnimation)
         {
            _loc9_ = param1.position.clone();
            _loc9_.y = _loc9_.y - param1.nowAnimation.height / 2;
            if(param1 is MonsterEntity)
            {
               _loc9_.x += param1.direction * RoleConfigVO(MonsterEntity(param1).manConfigVo).targetCenter.x;
               _loc7_ = Number(RoleConfigVO(ManEntity(param1).manConfigVo).targetCenter.y);
               _loc9_.y -= _loc7_;
               if(RoleConfigVO(MonsterEntity(param1).manConfigVo).locateCenter)
               {
                  _loc9_ = param1.position.clone();
                  _loc9_.x = _loc9_.x + param1.direction * RoleConfigVO(MonsterEntity(param1).manConfigVo).locateCenter.x;
                  _loc9_.y += RoleConfigVO(MonsterEntity(param1).manConfigVo).locateCenter.y;
               }
            }
            else if(param1 is RoleEntity)
            {
               if(RoleConfigVO(RoleEntity(param1).manConfigVo).locateCenter)
               {
                  _loc9_ = param1.position.clone();
                  _loc9_.x = _loc9_.x + param1.direction * RoleConfigVO(RoleEntity(param1).manConfigVo).locateCenter.x;
                  _loc9_.y += RoleConfigVO(RoleEntity(param1).manConfigVo).locateCenter.y;
               }
            }
         }
         _loc12_ = 0;
         while(_loc12_ < this.pos.length)
         {
            _loc8_ = _loc6_.clone();
            _loc3_ = _loc2_.add(this.pos[_loc12_]);
            _loc11_ = ros[_loc12_];
            if(param1)
            {
               _loc4_ = _loc9_.subtract(_loc3_);
               _loc11_ = _loc4_.angle;
            }
            else
            {
               _loc8_.shootTime = 1000;
            }
            _loc8_.shootSpeedX = _sk.direction * _loc6_.shootSpeedX * Math.cos(_loc11_);
            _loc8_.shootSpeedY = _loc6_.shootSpeedX * Math.sin(_loc11_);
            if(!param1)
            {
            }
            _loc5_ = _sk.addSKillEntity("effect5_1",_loc8_,_loc3_,true,this._sk.userVo.campId);
            _loc12_++;
         }
         this._sk.destory();
         BattleModelManager.getIns().removeEntityByUid(this._sk.Id,false);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_sk.nowAnimation && _sk.nowAnimation.currentFrame >= 25 && _isAddStatic == false)
         {
            addStatic();
            GameFrame.juggler.remove(this);
            _isAddStatic = true;
            _isReady = true;
         }
      }
      
      private function addStatic() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapSprite = null;
         _loc2_ = 0;
         while(_loc2_ < pos.length)
         {
            _loc1_ = new BitmapSprite(stopTs);
            _sk.display.addChild(_loc1_);
            _loc1_.loop = false;
            GameFrame.juggler.add(_loc1_);
            _loc1_.x = pos[_loc2_].x;
            _loc1_.y = pos[_loc2_].y;
            _loc1_.rotation = ros[_loc2_] * 180 / 3.141592653589793;
            _statics.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _statics.length)
         {
            BitmapSprite(_statics[_loc1_]).destroy();
            _loc1_++;
         }
         GameFrame.juggler.remove(this);
         _statics = [];
      }
   }
}

