package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.MathUtil;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import modules.ApplicationFacade;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.entitys.others.EnterAddBuffEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class Fuwen extends WTrigger
   {
      
      private var triggers:Object;
      
      private var queue:Array = [];
      
      private var success_condition_buffs:Array;
      
      private var monsterArr:Array;
      
      private var needCheckMonsterDead:Boolean;
      
      private var time1:int = 0;
      
      private var enterBuff:EnterAddBuffEntity;
      
      private var enterBuffTime:int;
      
      private var colorNames:Array;
      
      private var getBuffIds:Array = [];
      
      private var isClear:Boolean;
      
      private var rnds:Array;
      
      private var completeObjectNames:Array = [];
      
      private var completeObjectAnis:Array = [];
      
      private var onFailActives:Array;
      
      private var onFailFloors:Array;
      
      private var completeTime:int = 0;
      
      public function Fuwen(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc2_:int = 0;
         var _loc1_:* = undefined;
         super.init();
         rnds = MathUtil.randNum(0,2);
         _loc2_ = 0;
         while(_loc2_ < this.triggerNames.length)
         {
            _loc1_ = Prefab.getObjByName(this.triggerNames[_loc2_]);
            if(_loc1_ is WTrigger)
            {
               WTrigger(_loc1_).LoadRes(this.objvo.properties.resourceId,"idle" + (rnds[_loc2_] + 1));
               this.completeObjectAnis.push("idle" + (rnds[_loc2_] + 1));
            }
            _loc2_++;
         }
         this.completeObjectNames = this.objvo.properties.completeObjectNames.split(",");
         this.onFailActives = this.objvo.properties.onFailActives.split(",");
         this.onFailFloors = this.objvo.properties.onFailFloors.split(",");
         trace("this.completeObjectNames",this.completeObjectNames);
         trace("this.completeObjectAnis",this.completeObjectAnis);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:WTrigger = null;
         var _loc4_:Array = null;
         super.advanceTime(param1);
         this.time1 += param1;
         if(this.time1 >= 1000)
         {
            this.time1 -= 1000;
            this.checkFinish();
         }
         if(this.completeTime > 0)
         {
            this.completeTime -= param1;
            if(this.completeTime <= 0)
            {
               if(this.objvo.properties.onCompleteActives)
               {
                  _loc3_ = this.objvo.properties.onCompleteActives.split(",");
                  _loc5_ = 0;
                  while(_loc5_ < _loc3_.length)
                  {
                     _loc2_ = Prefab.getObjByName(_loc3_[_loc5_]);
                     if(_loc2_)
                     {
                        _loc2_.active = true;
                        _loc2_.PlayAni("idle1");
                        if(_loc2_.Mc)
                        {
                           _loc2_.Mc.addEventListener("enterFrame",this.one1);
                        }
                     }
                     _loc5_++;
                  }
               }
               if(this.objvo.properties.onCompleteDelItems)
               {
                  _loc4_ = this.objvo.properties.onCompleteDelItems.split(",");
                  devLocal_activeObj(_loc4_,false);
               }
               this.destroy();
            }
         }
      }
      
      protected function one1(param1:Event) : void
      {
         var _loc3_:Point = null;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_ && (_loc2_.currentLabel == "@shake1" || _loc2_.currentLabel == "@shake2" || _loc2_.currentLabel == "@shake3"))
         {
            _loc3_ = new Point(_loc2_.parent.x,_loc2_.parent.y);
            ApplicationFacade.getInstance().sendNotification("nfShake",_loc3_);
            if(_loc2_.currentFrame >= _loc2_.totalFrames)
            {
               _loc2_.removeEventListener("enterFrame",this.one1);
            }
         }
      }
      
      private function devLocal_activeObj(param1:*, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         _loc4_ = 0;
         for(; _loc4_ < param1.length; _loc4_++)
         {
            _loc3_ = Prefab.getObjByName(param1[_loc4_]);
            if(_loc3_ is WTrigger)
            {
               WTrigger(_loc3_).active = param2;
            }
            else if(_loc3_ is RigidBody)
            {
               _loc3_.active = param2;
            }
            else if(!_loc3_)
            {
               _loc3_ = BattleMap.Ins.map.getEntityByName(param1[_loc4_]);
               if(_loc3_)
               {
                  try
                  {
                     _loc3_.active = param2;
                  }
                  catch(error:Error)
                  {
                  }
                  continue;
               }
            }
         }
      }
      
      private function checkFinish() : void
      {
         var _loc4_:int = 0;
         var _loc3_:WTrigger = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < this.completeObjectNames.length)
         {
            _loc3_ = Prefab.getObjByName(this.completeObjectNames[_loc4_]);
            if(_loc3_)
            {
               if(_loc3_.objvo.properties.defaultAnimation)
               {
                  if(_loc3_.objvo.properties.defaultAnimation == this.completeObjectAnis[_loc4_])
                  {
                     _loc2_++;
                  }
                  else
                  {
                     _loc1_++;
                  }
               }
            }
            _loc4_++;
         }
         if(_loc2_ >= this.completeObjectNames.length)
         {
            win();
         }
         else if(_loc2_ + _loc1_ >= this.completeObjectNames.length)
         {
            fail();
         }
      }
      
      private function fail() : void
      {
         var _loc3_:int = 0;
         var _loc2_:WTrigger = null;
         var _loc4_:int = 0;
         _loc2_ = null;
         _loc4_ = 0;
         var _loc1_:WTrigger = null;
         _loc3_ = 0;
         while(_loc3_ < onFailFloors.length)
         {
            _loc2_ = Prefab.getObjByName(this.onFailFloors[_loc3_]);
            if(_loc2_)
            {
               _loc2_.active = true;
               _loc2_.PlayAni("idle2");
            }
            _loc3_++;
         }
         _loc4_ = 0;
         while(_loc4_ < onFailActives.length)
         {
            _loc2_ = Prefab.getObjByName(this.onFailActives[_loc4_]);
            if(_loc2_)
            {
               _loc2_.active = true;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < completeObjectNames.length)
         {
            _loc1_ = Prefab.getObjByName(this.completeObjectNames[_loc4_]);
            if(_loc1_)
            {
               _loc1_.active = false;
               delete _loc1_.objvo.properties.defaultAnimation;
            }
            _loc4_++;
         }
      }
      
      private function win() : void
      {
         var _loc1_:int = int(this.objvo.properties.gateTriggerID || 1111);
         BattleMap.Ins.map.findEntityByTriggerID(_loc1_);
         this.completeTime = 1000;
      }
   }
}

