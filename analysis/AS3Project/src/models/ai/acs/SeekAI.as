package models.ai.acs
{
   import com.game.utils.Vector2D;
   import com.wdcgame.astart.world.aStar.Node;
   import flash.geom.Rectangle;
   import models.ai.AITree;
   import models.managers.BattleModelManager;
   import viewers.entitys.boats.BoatEntity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class SeekAI extends AIBasic
   {
      
      private var pos:Vector2D = new Vector2D();
      
      private var me:ManEntity;
      
      private var seekTarget:ManEntity;
      
      private var _direction:int = 0;
      
      private var skillRange:Array;
      
      private var _nowTime2:int = 0;
      
      private var skillToward:int;
      
      private var _noSkillRange:Boolean;
      
      private var _goSeekSkill:Boolean;
      
      private var _seekTargetPos:Vector2D;
      
      private var walkSpeed:Number;
      
      private var _path:Vector.<Node>;
      
      private var _pathInd:int;
      
      private var _target:Vector2D;
      
      public function SeekAI(param1:ManEntity, param2:ManEntity, param3:Array, param4:int, param5:Number, param6:Number = 0)
      {
         this.walkSpeed = param6;
         this.skillRange = param3;
         this.skillToward = param4;
         this.seekTarget = param2;
         this.me = param1;
         this._totalTime = param5;
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc3_:Vector2D = null;
         var _loc7_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Boolean = false;
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _pathInd = 0;
            _loc3_ = me.position.clone();
            _loc7_ = me.position.clone();
            _loc6_ = seekTarget.position.clone();
            _loc1_ = _loc6_.clone();
            _loc10_ = int(BoatEntity(me).getXdir());
            _loc8_ = int(BoatEntity(me).getYdir());
            _loc5_ = int(BoatEntity(me).faceDirection);
            _loc4_ = 1;
            if(_loc7_.x < _loc6_.x)
            {
               _loc4_ = -1;
            }
            _loc9_ = 1;
            if(_loc7_.y < _loc6_.y)
            {
               _loc9_ = -1;
            }
            else if(_loc7_.y == _loc6_.y)
            {
               _loc9_ = 0;
            }
            _loc1_.x += skillRange[1] * _loc4_;
            _loc1_.y += skillRange[3] * _loc9_;
            _loc1_.x += -32 * _loc4_;
            _loc1_.y += -32 * _loc9_;
            if(_loc4_ == 1)
            {
               if(_loc1_.x < _loc7_.x)
               {
                  _loc3_.x = _loc1_.x;
               }
            }
            else if(_loc4_ == -1)
            {
               if(_loc1_.x > _loc7_.x)
               {
                  _loc3_.x = _loc1_.x;
               }
            }
            if(_loc9_ == -1)
            {
               if(_loc1_.y > _loc7_.y)
               {
                  _loc3_.y = _loc1_.y;
               }
            }
            else if(_loc9_ == 1)
            {
               if(_loc1_.y < _loc7_.y)
               {
                  _loc3_.y = _loc1_.y;
               }
            }
            if(BattleModelManager.getIns().levelInfo.isSeaWar())
            {
               _loc2_ = BattleModelManager.getIns().checkInBoatRance(me.position,seekTarget.position,skillRange);
               if(_loc2_)
               {
                  destroy();
                  return;
               }
            }
            _loc3_ = _loc6_.clone();
            _path = BattleModelManager.getIns().getPath(_loc3_,_loc7_);
            if(!_path || _path.length == 0)
            {
               destroy();
               return;
            }
         }
         reP2();
         super.init();
      }
      
      private function reP2() : void
      {
         var _loc12_:* = null;
         var _loc19_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc21_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc15_:Vector2D = null;
         var _loc11_:int = 0;
         var _loc20_:Number = NaN;
         var _loc8_:Vector2D = me.position.clone();
         var _loc18_:Vector2D = seekTarget.position.clone();
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc18_ = getPosByPath();
         }
         if(_pathInd > 0)
         {
            BoatEntity(me).updateDirection2(_path[_pathInd].world_x - _path[_pathInd - 1].world_x,_path[_pathInd].world_y - _path[_pathInd - 1].world_y);
         }
         _seekTargetPos = _loc18_;
         var _loc13_:Rectangle = new Rectangle(0,0);
         var _loc2_:int = 1;
         var _loc9_:int = 1;
         if(this.skillRange && this.skillRange[0] == 0 && this.skillRange[1] == 0)
         {
            this.skillRange = AITree(this.parentNode.parent).getAttackRange2();
         }
         if(!this.skillRange)
         {
            this.skillRange = [0,0,0,0];
            if(this.target.getMoveType() != 1)
            {
               this.skillRange = [0,50,0,50];
            }
            _noSkillRange = true;
         }
         else
         {
            _noSkillRange = false;
         }
         _goSeekSkill = false;
         _loc11_ = 0;
         while(_loc11_ < skillRange.length)
         {
            if(int(skillRange[_loc11_]) != 0)
            {
               _goSeekSkill = true;
               break;
            }
            _loc11_++;
         }
         _loc7_ = Number(this.skillRange[0]);
         _loc19_ = Number(this.skillRange[1]);
         _loc22_ = Number(this.skillRange[2]);
         _loc21_ = Number(this.skillRange[3]);
         _loc23_ = int(skillRange[1]) - int(skillRange[0]);
         if(_loc18_.x >= _loc8_.x)
         {
            _loc2_ = -1;
         }
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc2_ = 1;
         }
         if(_loc18_.y <= _loc8_.y)
         {
            _loc9_ = -1;
            _loc20_ = _loc18_.y + _loc21_;
         }
         else
         {
            _loc20_ = _loc18_.y + _loc22_;
         }
         _loc20_ = _loc18_.y - 10 - _loc21_;
         var _loc10_:Vector2D = new Vector2D(_loc18_.x + _loc19_ * _loc2_,_loc20_);
         var _loc16_:Vector2D = new Vector2D(_loc18_.x + _loc7_ * _loc2_,_loc20_);
         _loc15_ = _loc10_.subtract(_loc8_);
         var _loc17_:Number = _loc15_.length;
         _loc15_ = _loc16_.subtract(_loc8_);
         var _loc3_:Number = _loc15_.length;
         var _loc6_:Vector2D = _loc10_;
         if(_loc17_ > _loc3_)
         {
            _loc6_ = _loc16_;
         }
         if(_loc6_.x > me.screenRange.x + me.screenRange.width - 50)
         {
            _loc2_ = -1;
            if(BattleModelManager.getIns().levelInfo.isSeaWar())
            {
               _loc2_ = 1;
            }
            _loc6_.x = _loc18_.x + _loc7_ * _loc2_;
         }
         else if(_loc6_.x < me.screenRange.x + 50)
         {
            _loc2_ = 1;
            _loc6_.x = _loc18_.x + _loc7_ * _loc2_;
         }
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc6_ = _loc18_;
         }
         _loc15_ = _loc6_.subtract(_loc8_);
         if(walkSpeed == 0)
         {
            walkSpeed = target.userVo.walkSpeed;
         }
         if(target.userVo.isPk)
         {
            walkSpeed = target.run_accelerationMax;
         }
         var _loc1_:Number = walkSpeed * Math.cos(_loc15_.angle);
         var _loc4_:Number = walkSpeed * Math.sin(_loc15_.angle);
         var _loc14_:Number = _loc15_.length / walkSpeed * 1000 / 3;
         if(_totalTime < 1)
         {
            _totalTime = _loc14_ + 66;
         }
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _totalTime = 10000;
         }
         var _loc5_:Boolean = BattleModelManager.getIns().checkInRance(me.position,seekTarget.position,me.direction,skillRange,skillToward);
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc5_ = BattleModelManager.getIns().checkInBoatRance(me.position,seekTarget.position,skillRange);
         }
         if(_loc5_ && _goSeekSkill)
         {
            _loc1_ = 0;
            _loc4_ = 0;
         }
         if(target.userVo.isPk)
         {
            me.toRun();
         }
         else if(!PlayerEntity(me).buff_yuan_xian)
         {
            me.toWalk();
         }
         if(!me.getCanMove() || PlayerEntity(me).buff_yuan_xian)
         {
            _loc1_ = _loc4_ = 0;
         }
         me.setVelocity(_loc1_,_loc4_,target.userVo.isPk);
      }
      
      private function getPosByPath() : Vector2D
      {
         _target = new Vector2D(_path[_pathInd].world_x * 32 + 16,_path[_pathInd].world_y * 32 + 16);
         return _target;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:Boolean = false;
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            if(me.position.subtract(_target).length < 32)
            {
               _pathInd = _pathInd + 1;
               if(_pathInd < _path.length)
               {
                  reP2();
               }
               else
               {
                  destroy();
               }
            }
         }
         _nowTime += param1;
         _nowTime2 += param1;
         if(_nowTime2 >= 1000 && this._goSeekSkill == false)
         {
            _nowTime2 -= 1000;
            reP2();
         }
         super.advanceTime(param1);
         if(this._totalTime > 0)
         {
            if(_nowTime >= this._totalTime && this._totalTime > 0)
            {
               destroy();
               return;
            }
         }
         var _loc3_:Boolean = BattleModelManager.getIns().checkInRance(me.position,seekTarget.position,me.direction,skillRange,skillToward);
         if(this.parentNode)
         {
            _loc4_ = Boolean(AITree(this.parentNode.parent).getCanAttack());
         }
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc3_ = BattleModelManager.getIns().checkInBoatRance(me.position,seekTarget.position,skillRange);
         }
         if(_loc3_ && this._goSeekSkill)
         {
            destroy();
         }
         if(_loc4_ && _noSkillRange)
         {
            destroy();
         }
         else if(this._goSeekSkill && !_loc4_)
         {
            _loc2_ = _seekTargetPos.equals(seekTarget.position);
            if(!_loc2_)
            {
               if(_nowTime2 >= 2000)
               {
                  _nowTime2 -= 2000;
                  if(BattleModelManager.getIns().levelInfo.isSeaWar())
                  {
                     if(_pathInd < _path.length)
                     {
                        reP2();
                     }
                     else
                     {
                        destroy();
                     }
                  }
                  else
                  {
                     reP2();
                  }
               }
            }
         }
      }
   }
}

