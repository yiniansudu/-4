package viewers.entitys.man.enemys
{
   import com.game.engine.animation.Tween;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.nape.WaterBody;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class E3865 extends MonsterEntity
   {
      
      private var effect1HideTime:int;
      
      private var temp_effect1HideTime:int;
      
      private var skill2_addAttackedBuffs:Array;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var hideLayersObj:Object;
      
      private var _hideTime:Number = 0;
      
      private var skill5_activeObjs:Array;
      
      private var skill5_inactiveObjs:Array;
      
      public function E3865()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.effect1HideTime = 12000;
         this.skill2_addAttackedBuffs = [];
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill2_addAttackedBuffs = this.userVo.configVo.param2.skill2.addAttackedBuffs;
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
               this.hideLayersObj = this.userVo.configVo.param2.hideLayers;
               this.skill5_activeObjs = this.userVo.configVo.param2.activeObjs;
               this.skill5_inactiveObjs = this.userVo.configVo.param2.inactiveObjs;
            }
         }
         catch(error:Error)
         {
         }
         if(skill5_activeObjs)
         {
            this.activeObj(skill5_activeObjs,false);
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_hideTime > 0)
         {
            _hideTime -= param1;
            if(_hideTime <= 0)
            {
               this.hideLayer();
            }
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:int = currentActionState;
         super.onHurt();
         if(_loc1_ == 72)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.toIdle();
            this.toAttack(42);
            if(_attackUserVo && this.skill2_addAttackedBuffs.length > 0)
            {
               BuffModelManager.getIns().createBuff(this.skill2_addAttackedBuffs,[],1,_attackUserVo);
            }
         }
      }
      
      override public function attacked3(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null, param4:PlayerEntity = null) : void
      {
         super.attacked3(param1,param2,param3,param4);
         var _loc5_:SkillEntity = param4 as SkillEntity;
         if(_loc5_ && (_loc5_.effName == "effect1_1" || _loc5_.effName == "effect1_3"))
         {
            if(_loc5_.skillConfigVo.subs.length > 0)
            {
               releaseSkc(_loc5_.skillConfigVo.subs[0],true,param1.position.clone());
            }
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc9_:Vector2D = null;
         var _loc5_:Vector.<ICollide> = undefined;
         var _loc8_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:TMXLayer = null;
         var _loc2_:Tween = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "skill1ToTeleport")
         {
            if(this.body)
            {
               _loc9_ = this.position.clone();
               _loc5_ = BattleModelManager.getIns().getCamp2Att();
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc3_ = _loc5_[_loc8_] as SkillEntity;
                  if(_loc3_ && _loc3_.effName == "effect1_3" && _loc3_.userVo == this.userVo)
                  {
                     _loc9_ = _loc3_.position.clone();
                  }
                  _loc8_++;
               }
               _loc9_.y += 30;
               if(_loc9_.x + 100 >= this.screenRange.x + this.screenRange.width)
               {
                  _loc9_.x = this.screenRange.x + this.screenRange.width - 100;
               }
               else if(_loc9_.x < 100)
               {
                  _loc9_.x = 100;
               }
               if(BattleModelManager.getIns().getRandom() > 0.3)
               {
                  _loc6_ = {
                     "x":0,
                     "y":0,
                     "pos":_loc9_,
                     "shootFrame":0,
                     "type":"teleport",
                     "locateTarget":0
                  };
                  new SkillTeleport(this,new SkillParam(_loc6_),null);
               }
            }
         }
         else if(param1.frameLabel == "skill5_showLayer")
         {
            if(this.hideLayersObj)
            {
               _loc7_ = 0;
               while(_loc7_ < this.hideLayersObj.names.length)
               {
                  _loc4_ = this.getBgByName(this.hideLayersObj.names[_loc7_]);
                  if(_loc4_)
                  {
                     _loc4_.alpha = 0;
                     _loc4_.visible = true;
                     _loc2_ = new Tween(_loc4_,1000);
                     _loc2_.animate("alpha",1);
                     if(GameFrame.juggler)
                     {
                        GameFrame.juggler.add(_loc2_);
                     }
                  }
                  _loc7_++;
               }
               _hideTime = this.hideLayersObj.time;
            }
            if(skill5_activeObjs)
            {
               this.activeObj(skill5_activeObjs,true);
            }
            if(skill5_inactiveObjs)
            {
               this.activeObj(skill5_inactiveObjs,false);
            }
         }
      }
      
      private function hideLayer() : void
      {
         var bg:TMXLayer;
         var t:Tween;
         var j:int = 0;
         while(j < this.hideLayersObj.names.length)
         {
            bg = this.getBgByName(this.hideLayersObj.names[j]);
            if(bg)
            {
               bg.alpha = 1;
               t = new Tween(bg,1000);
               t.animate("alpha",0);
               t.onComplete = function():void
               {
                  bg.visible = false;
               };
               if(GameFrame.juggler)
               {
                  GameFrame.juggler.add(t);
               }
            }
            j = j + 1;
         }
         if(skill5_activeObjs)
         {
            this.activeObj(skill5_activeObjs,false);
         }
         if(skill5_inactiveObjs)
         {
            this.activeObj(skill5_inactiveObjs,true);
         }
      }
      
      private function showBgs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = this.getBgByName(param1[_loc3_]);
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function activeObj(param1:*, param2:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:* = undefined;
         var _loc3_:WaterBody = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = Prefab.getObjByName(param1[_loc5_]);
            if(_loc4_ is WTrigger)
            {
               WTrigger(_loc4_).active = param2;
            }
            else if(_loc4_ is RigidBody)
            {
               _loc4_.active = param2;
            }
            else
            {
               if(!_loc4_)
               {
                  _loc4_ = BattleMap.Ins.map.getEntityByName(param1[_loc5_]);
                  if(_loc4_)
                  {
                     try
                     {
                        _loc4_.active = param2;
                     }
                     catch(error:Error)
                     {
                     }
                  }
               }
               if(!_loc4_)
               {
                  _loc3_ = BattleMap.Ins.map.getWaterByName(param1[_loc5_]);
                  if(_loc3_)
                  {
                     _loc3_.active = param2;
                  }
               }
            }
            _loc5_++;
         }
      }
   }
}

