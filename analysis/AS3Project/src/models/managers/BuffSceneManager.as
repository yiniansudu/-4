package models.managers
{
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.Singleton;
   import controllers.team2.TeamHorseModelManager;
   import models.GameData;
   import models.vo.BuffSceneConfigVo;
   import models.vo.BuffSceneVo;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   
   public class BuffSceneManager extends Singleton implements IAnimatable
   {
      
      public static const suitBuffId:int = 8013901;
      
      private var _buffSceneVos:Vector.<BuffSceneVo> = new Vector.<BuffSceneVo>();
      
      private var _buffSceneOldVos:Vector.<BuffSceneVo> = new Vector.<BuffSceneVo>();
      
      private var _startTime:int;
      
      private var _started:Boolean;
      
      public function BuffSceneManager()
      {
         super();
      }
      
      public static function getIns() : BuffSceneManager
      {
         return Singleton.getIns(BuffSceneManager);
      }
      
      public function get buffSceneVos() : Vector.<BuffSceneVo>
      {
         return _buffSceneVos;
      }
      
      public function set data(param1:Object) : void
      {
         var _loc2_:int = 0;
         _buffSceneVos.length = 0;
         if(param1.buffs)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.buffs.length)
            {
               pushBuff(param1.buffs[_loc2_]);
               _loc2_++;
            }
         }
         syncTimedBuffsToSave();
      }
      
      public function getNewBuffName(param1:Object) : String
      {
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:BuffSceneConfigVo = null;
         var _loc2_:String = "";
         if(param1.buffs && param1.buffs.length > _buffSceneVos.length)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.buffs.length)
            {
               _loc3_ = false;
               _loc5_ = 0;
               while(_loc5_ < _buffSceneVos.length)
               {
                  if(param1.buffs[_loc6_].buffId == _buffSceneVos[_loc5_].id)
                  {
                     _loc3_ = true;
                  }
                  _loc5_++;
               }
               if(_loc3_ == false)
               {
                  _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(param1.buffs[_loc6_].buffId);
                  if(!_loc4_)
                  {
                     throw new Error(param1.buffs[_loc6_].buffId);
                  }
                  _loc2_ = "：" + _loc4_.name;
               }
               _loc6_++;
            }
         }
         return _loc2_;
      }
      
      public function addBuffData(param1:Object) : void
      {
         pushBuff(param1);
         syncTimedBuffsToSave();
      }
      
      public function removeBuffData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.buffId);
         _loc2_ = 0;
         while(_loc2_ < _buffSceneVos.length)
         {
            if(_buffSceneVos[_loc2_].configId == _loc3_)
            {
               removeSavedTimedBuff(_buffSceneVos[_loc2_]);
               _buffSceneVos.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         syncTimedBuffsToSave();
      }
      
      public function get hasNewYearBuff() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Array = [32001,32002,32003];
         _loc3_ = 0;
         while(_loc3_ < _buffSceneVos.length)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_buffSceneVos[_loc3_].configId == _loc1_[_loc2_])
               {
                  return true;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get hasAllTheYearBuff() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Array = [32004,42004,72004];
         _loc3_ = 0;
         while(_loc3_ < _buffSceneVos.length)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_buffSceneVos[_loc3_].configId == _loc1_[_loc2_])
               {
                  return true;
               }
               _loc2_++;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         _buffSceneOldVos.length = 0;
         _buffSceneOldVos = _buffSceneVos.concat();
         _loc2_ = 0;
         while(_loc2_ < _buffSceneVos.length)
         {
            _loc1_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().entitieId;
            BuffModelManager.getIns().delByconfigId(_loc1_,_buffSceneVos[_loc2_].buffId);
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc1_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().entitieId;
               BuffModelManager.getIns().delByconfigId(_loc1_,_buffSceneVos[_loc2_].buffId);
            }
            _loc2_++;
         }
         _buffSceneVos.length = 0;
      }
      
      public function clearSuit() : void
      {
         var _loc1_:Number = UserModelManager.getIns().playerUserVo1.getCurrentUVO().entitieId;
         BuffModelManager.getIns().delByconfigId(_loc1_,8013901);
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc1_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().entitieId;
            BuffModelManager.getIns().delByconfigId(_loc1_,8013901);
         }
      }
      
      public function RemovePlayerBuffs() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         _loc2_ = 0;
         while(_loc2_ < _buffSceneVos.length)
         {
            _loc1_ = UserModelManager.getIns().playerUserVo1.getCurrentUVO().entitieId;
            BuffModelManager.getIns().delByconfigId(_loc1_,_buffSceneVos[_loc2_].buffId);
            if(UserModelManager.getIns().playerUserVo2)
            {
               _loc1_ = UserModelManager.getIns().playerUserVo2.getCurrentUVO().entitieId;
               BuffModelManager.getIns().delByconfigId(_loc1_,_buffSceneVos[_loc2_].buffId);
            }
            _loc2_++;
         }
      }
      
      public function pushBuff(param1:Object) : void
      {
         var _loc4_:BuffSceneVo = null;
         var _loc5_:int = 0;
         var _loc2_:BuffSceneConfigVo = ItemVoManager.getIns().getBuffSceneConfigVoById(param1.buffId);
         var _loc3_:BuffSceneVo = new BuffSceneVo();
         _loc3_.id = param1.id;
         _loc3_.num = param1.number;
         _loc3_.time = param1.endTime;
         _loc3_.forever = _loc3_.time == -1;
         if(_loc3_.num > 0)
         {
            _loc3_.consumeType = 1;
         }
         else
         {
            _loc3_.consumeType = 0;
         }
         if(!_loc2_)
         {
            throw new Error(param1.buffId);
         }
         _loc3_.buffId = _loc2_.buffId;
         _loc3_.configId = param1.buffId;
         _loc3_.eid = param1.eid;
         _loc3_.skid = param1.skid;
         // Timed scene buffs with the same underlying effect and source are one
         // active benefit. Refresh their timer without stacking effect or duration.
         if(_loc3_.consumeType == 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _buffSceneVos.length)
            {
               _loc4_ = _buffSceneVos[_loc5_];
               if(_loc4_.consumeType == 0 && sameBuffSource(_loc4_,_loc3_))
               {
                  if(_loc3_.forever || (!_loc4_.forever && _loc3_.time > _loc4_.time))
                  {
                     _loc4_.id = _loc3_.id;
                     _loc4_.configId = _loc3_.configId;
                     _loc4_.time = _loc3_.time;
                     _loc4_.forever = _loc3_.forever;
                  }
                  return;
               }
               _loc5_++;
            }
         }
         _buffSceneVos.push(_loc3_);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         // Scene buffs are combat-duration benefits. Town and menus do not consume time.
         if(GameData.playerIsInTown)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _buffSceneVos.length)
         {
            if(_buffSceneVos[_loc4_].consumeType == 0)
            {
               _buffSceneVos[_loc4_].time -= param1;
               if(_buffSceneVos[_loc4_].forever)
               {
                  _buffSceneVos[_loc4_].time = 1;
               }
               if(_buffSceneVos[_loc4_].time <= 0 && _buffSceneVos[_loc4_].forever == false)
               {
                  _buffSceneVos[_loc4_].time = 0;
                  _buffSceneVos[_loc4_].die = true;
                  _loc2_++;
               }
            }
            _loc4_++;
         }
         if(_loc2_ > 0)
         {
            // Persist zero while the expired entries still exist in the manager.
            // The save service drops them on the next load without consuming wall time.
            syncTimedBuffsToSave();
            _loc3_ = _buffSceneVos.length - 1;
            while(_loc3_ >= 0)
            {
               if(_buffSceneVos[_loc3_].die)
               {
                  _buffSceneVos.splice(_loc3_,1);
               }
               _loc3_--;
            }
            ApplicationFacade.getInstance().sendNotification("NF_DEL_SCENE_BUFF",null);
            _loc2_--;
         }
         _loc2_ = -1;
         syncTimedBuffsToSave();
      }

      private function syncTimedBuffsToSave() : void
      {
         var save:Object = LocalServerMethod.curSave;
         if(!save || !save.buffs)
         {
            return;
         }
         var seen:Object = {};
         var saveIndex:int = save.buffs.length - 1;
         while(saveIndex >= 0)
         {
            var record:Object = save.buffs[saveIndex];
            if(record.endTime != -1)
            {
               var matched:BuffSceneVo = null;
               for each(var scene:BuffSceneVo in _buffSceneVos)
               {
                  if(scene.consumeType == 0 && sameSavedTimedBuff(record,scene))
                  {
                     matched = scene;
                     break;
                  }
               }
               if(matched)
               {
                  var key:String = savedTimedBuffKey(record);
                  if(!seen[key])
                  {
                     record.endTime = Math.max(0,matched.time);
                     seen[key] = true;
                  }
                  else
                  {
                     save.buffs.splice(saveIndex,1);
                  }
               }
            }
            saveIndex--;
         }
      }

      private function removeSavedTimedBuff(scene:BuffSceneVo) : void
      {
         var save:Object = LocalServerMethod.curSave;
         if(!save || !save.buffs || !scene || scene.consumeType != 0)
         {
            return;
         }
         var index:int = save.buffs.length - 1;
         while(index >= 0)
         {
            var record:Object = save.buffs[index];
            if(record.endTime != -1 && sameSavedTimedBuff(record,scene))
            {
               save.buffs.splice(index,1);
            }
            index--;
         }
      }

      private function sameSavedTimedBuff(record:Object, scene:BuffSceneVo) : Boolean
      {
         var recordEntity:Number = Number(record.eid);
         var sameEntity:Boolean = scene.eid == recordEntity || (isNaN(scene.eid) && isNaN(recordEntity));
         return int(record.buffId) == scene.configId && String(record.id) == String(scene.buffId) &&
            sameEntity && int(record.skid) == scene.skid;
      }

      private function savedTimedBuffKey(record:Object) : String
      {
         return String(record.buffId) + ":" + String(record.id) + ":" + String(record.eid) + ":" + String(record.skid);
      }

      private function sameBuffSource(left:BuffSceneVo, right:BuffSceneVo) : Boolean
      {
         var sameEntity:Boolean = left.eid == right.eid || (isNaN(left.eid) && isNaN(right.eid));
         return left.buffId == right.buffId && sameEntity && left.skid == right.skid;
      }

      private function sameBuffData(scene:BuffSceneVo, data:Object, buffId:int) : Boolean
      {
         var entityId:Number = Number(data.eid);
         var sameEntity:Boolean = scene.eid == entityId || (isNaN(scene.eid) && isNaN(entityId));
         return scene.buffId == buffId && sameEntity && scene.skid == int(data.skid);
      }
      
      public function Start(param1:int) : void
      {
         var _loc4_:int = 0;
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            return;
         }
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         var _loc3_:Number = 0;
         _loc4_ = 0;
         while(_loc4_ < _buffSceneVos.length)
         {
            if(_buffSceneVos[_loc4_].consumeType == 0)
            {
               _buffSceneVos[_loc4_].time -= _loc3_;
               if(_buffSceneVos[_loc4_].forever)
               {
                  _buffSceneVos[_loc4_].time = 1;
               }
            }
            addBuff(_buffSceneVos[_loc4_],param1);
            _loc4_++;
         }
         this.addSuitAttribute(param1);
      }
      
      public function addSuitAttribute(param1:int) : void
      {
         var _loc2_:Object = UserModelManager.getIns().playerUserVo1.suitAttribute;
         var _loc3_:Array = [8013901];
         if(param1 == 0)
         {
            BuffModelManager.getIns().createBuff(_loc3_,[],1,UserModelManager.getIns().playerUserVo1.getCurrentUVO(),null,null);
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               BuffModelManager.getIns().createBuff(_loc3_,[],1,UserModelManager.getIns().playerUserVo2.getCurrentUVO(),null,null);
            }
         }
         else if(param1 == 1)
         {
            BuffModelManager.getIns().createBuff(_loc3_,[],1,UserModelManager.getIns().playerUserVo1.getCurrentUVO(),null,null);
         }
         else if(param1 == 2)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               BuffModelManager.getIns().createBuff(_loc3_,[],1,UserModelManager.getIns().playerUserVo2.getCurrentUVO(),null,null);
            }
         }
      }
      
      public function StartByUpLevel(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Number = 0;
         if(_buffSceneOldVos)
         {
            _loc3_ = 0;
            while(_loc3_ < _buffSceneOldVos.length)
            {
               _buffSceneVos.push(_buffSceneOldVos[_loc3_]);
               _loc3_++;
            }
         }
         _loc4_ = 0;
         while(_loc4_ < _buffSceneVos.length)
         {
            if(_buffSceneVos[_loc4_].consumeType == 0)
            {
               _buffSceneVos[_loc4_].time -= _loc2_;
               if(_buffSceneVos[_loc4_].forever)
               {
                  _buffSceneVos[_loc4_].time = 1;
               }
            }
            addBuff(_buffSceneVos[_loc4_],param1);
            _loc4_++;
         }
         this.addSuitAttribute(param1);
         syncTimedBuffsToSave();
      }
      
      public function End() : void
      {
         var _loc1_:int = 0;
         _startTime = BattleModelManager.getIns().getGameTimer();
         _loc1_ = _buffSceneVos.length - 1;
         while(_loc1_ >= 0)
         {
            if(_buffSceneVos[_loc1_].id == 111)
            {
               removeSavedTimedBuff(_buffSceneVos[_loc1_]);
               _buffSceneVos.splice(_loc1_,1);
            }
            _loc1_--;
         }
         syncTimedBuffsToSave();
      }
      
      private function addBuff(param1:BuffSceneVo, param2:int) : void
      {
         if(param1.consumeType == 0)
         {
            if(param1.time > 0 && param1.buffId > 0)
            {
               if(param2 == 0)
               {
                  BuffModelManager.getIns().createBuff([param1.buffId],[],1,UserModelManager.getIns().playerUserVo1.getCurrentUVO(),null,param1);
                  if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
                  {
                     BuffModelManager.getIns().createBuff([param1.buffId],[],1,UserModelManager.getIns().playerUserVo2.getCurrentUVO(),null,param1);
                  }
               }
               else if(param2 == 1)
               {
                  BuffModelManager.getIns().createBuff([param1.buffId],[],1,UserModelManager.getIns().playerUserVo1.getCurrentUVO(),null,param1);
               }
               else if(param2 == 2)
               {
                  if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
                  {
                     BuffModelManager.getIns().createBuff([param1.buffId],[],1,UserModelManager.getIns().playerUserVo2.getCurrentUVO(),null,param1);
                  }
               }
            }
         }
      }
      
      public function removeBySkill(param1:Number, param2:SkillConfigVO) : void
      {
         var _loc3_:int = 0;
         _loc3_ = _buffSceneVos.length - 1;
         while(_loc3_ >= 0)
         {
            if(_buffSceneVos[_loc3_].eid == param1 && _buffSceneVos[_loc3_].skid == param2.id)
            {
               removeSavedTimedBuff(_buffSceneVos[_loc3_]);
               _buffSceneVos.splice(_loc3_,1);
            }
            _loc3_--;
         }
         syncTimedBuffsToSave();
      }
      
      public function updateBattle(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc3_:Object = null;
         var _loc6_:BuffSceneConfigVo = null;
         var _loc7_:int = 0;
         var _loc2_:Array = param1.buffs;
         var _loc5_:Boolean = true;
         var _loc8_:Boolean = false;
         _loc9_ = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc8_ = false;
            _loc3_ = _loc2_[_loc9_];
            _loc6_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc3_.buffId);
            _loc7_ = 0;
            while(_loc7_ < _buffSceneVos.length)
            {
               if(sameBuffData(_buffSceneVos[_loc7_],_loc3_,_loc6_.buffId))
               {
                  var incomingTime:Number = Number(_loc3_.endTime);
                  if(_buffSceneVos[_loc7_].forever || incomingTime == -1)
                  {
                     _buffSceneVos[_loc7_].time = -1;
                     _buffSceneVos[_loc7_].forever = true;
                  }
                  else if(incomingTime > _buffSceneVos[_loc7_].time)
                  {
                     _buffSceneVos[_loc7_].time = incomingTime;
                  }
                  _loc8_ = true;
                  break;
               }
               _loc7_++;
            }
            if(_loc8_ == false)
            {
               _loc5_ = false;
               break;
            }
            _loc9_++;
         }
         if(_loc2_.length != _buffSceneVos.length)
         {
            _loc5_ = false;
         }
         if(_loc5_)
         {
            syncTimedBuffsToSave();
            return;
         }
         clear();
         this.clearSuit();
         for each(var _loc4_:Object in _loc2_)
         {
            pushBuff(_loc4_);
         }
         ApplicationFacade.getInstance().sendNotification("NF_UPDATE_BUFF_SCENE");
         Start(0);
         syncTimedBuffsToSave();
      }
      
      public function updateBuff(param1:Object) : void
      {
         if(param1.buffs)
         {
            updateBattle(param1);
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            if(BattleMap.Ins)
            {
               BattleMap.Ins.reInitSoulStone();
            }
         }
      }
   }
}

