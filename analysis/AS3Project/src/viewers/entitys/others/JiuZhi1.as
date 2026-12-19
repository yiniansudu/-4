package viewers.entitys.others
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.ManResourceManager;
   import models.vo.DropVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   
   public class JiuZhi1 extends BattleItemEntity
   {
      
      public static var CurrJiuZhi:JiuZhi1;
      
      public static var items:Array = [];
      
      private var isWakeUp:Boolean;
      
      private var _hitTrue:Boolean;
      
      private var _currTime:Number;
      
      private var skills:Array;
      
      private var times:Array;
      
      private var triggers:Object;
      
      private var loop:int;
      
      private var currMonsterTriggers:Array;
      
      private var _waitMonster:int;
      
      private var isWin:Boolean;
      
      public function JiuZhi1()
      {
         super();
      }
      
      override protected function getRes() : void
      {
         super.getRes();
         this.resourceVo.isItem = true;
      }
      
      override protected function buildIdle() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:CreateMonsterTrigger = null;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         super.advanceTime(param1);
         if(this._armature)
         {
            this._armature.advanceTime(param1 / 1000);
         }
         if(this._waitMonster > 0)
         {
            this._waitMonster -= param1;
            if(this._waitMonster <= 0)
            {
               currMonsterTriggers = null;
               JiuZhi1.CurrJiuZhi = null;
               if(!this.isWin)
               {
                  if(this.loop <= 0)
                  {
                     this.fail();
                  }
                  else
                  {
                     this.Enabled = true;
                     this._hitTrue = false;
                     this.ToPlay("idle");
                  }
               }
            }
         }
         if(currMonsterTriggers)
         {
            _loc4_ = true;
            _loc6_ = 0;
            while(_loc6_ < currMonsterTriggers.length)
            {
               _loc2_ = currMonsterTriggers[_loc6_];
               _loc3_ = true;
               _loc5_ = 0;
               while(_loc5_ < _loc2_.monsterBirths.length)
               {
                  if(_loc2_.monsterBirths[_loc5_].lifeTotal != 0)
                  {
                     _loc3_ = false;
                     break;
                  }
                  _loc5_++;
               }
               if(!_loc3_)
               {
                  _loc4_ = false;
                  break;
               }
               _loc6_++;
            }
            if(_loc4_)
            {
               currMonsterTriggers = null;
               this._waitMonster = this.properties.properties.waitMonsterDeadTime || 2000;
            }
         }
      }
      
      private function fail() : void
      {
         this.ToPlay("fail");
         this.Enabled = false;
         JiuZhi1.CurrJiuZhi = null;
         EventManager.emit("onJiuZhiFail");
         var _loc1_:int = JiuZhi1.items.indexOf(this.name);
         EventManager.emit("updateJiHuoIcon",{
            "ind":_loc1_,
            "frame":3
         });
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         if(this.deleted || isDie)
         {
            return;
         }
         ManResourceManager.getIns().buildResourceByMan(userVo.charID,param1,true);
         setAssets(ManResourceManager.getIns().getResourceByManId(userVo.charID));
         if(this.resourceVo && this.resourceVo.resourceType == 13)
         {
            if(this.properties.properties.hasOwnProperty("aniName_first"))
            {
            }
            this.times = this.properties.properties.times.split(",");
            this.triggers = JSON.parse(this.properties.properties.triggers);
            this.loop = this.properties.properties.loop;
            this.ToPlay(this.properties.properties.aniName_first || "idle");
            Sprite(this._display.getChildAt(0)).addChildAt(this._armature.display as DisplayObject,0);
            if(this.properties.properties.hasOwnProperty("scale"))
            {
               this._armature.display.scaleX = this.properties.properties.scale;
               this._armature.display.scaleY = this.properties.properties.scale;
            }
            GameFrame.juggler.add(this);
         }
         var _loc2_:Class = param1.loaderInfo.applicationDomain.getDefinition(ActionState.getName(1)) as Class;
         _nowMc = new _loc2_();
         this.buildHB(_nowMc);
         _nowMc.visible = false;
      }
      
      override protected function buildHB(param1:MovieClip) : void
      {
         super.buildHB(param1);
      }
      
      public function ToPlay(param1:String) : void
      {
         this.GotoPlay(param1);
      }
      
      override protected function GotoPlay(param1:String) : void
      {
         if(deleted || !GameFrame.juggler)
         {
            return;
         }
         trace("acstr=" + param1);
         this._armature.animation.gotoAndPlay(param1);
      }
      
      override public function destory() : void
      {
         if(this._armature)
         {
            this._armature.dispose();
            this._armature = null;
         }
         super.destory();
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         trace("onFrameEvent",param1.frameLabel);
         if(param1.target != this._armature)
         {
            return;
         }
         if(param1.frameLabel == "toSkill")
         {
            if(JiuZhi1.CurrJiuZhi)
            {
               return;
            }
            if(!this.skills && this.properties.properties.skills)
            {
               this.skills = this.properties.properties.skills.split(",");
            }
            _loc2_ = this.skills || [];
            if(_loc2_.length > 0)
            {
               _loc3_ = BattleModelManager.getIns().getRandom() * _loc2_.length;
               trace("ar[rnd]=" + _loc2_[_loc3_]);
               GotoPlay(_loc2_[_loc3_]);
            }
            Enabled = true;
         }
         else if(param1.frameLabel == "hitTrue")
         {
            this._hitTrue = true;
            this._currTime = GameFrame.time;
         }
         else if(param1.frameLabel == "hitFalse")
         {
            this._hitTrue = false;
         }
         else if(param1.frameLabel == "miss")
         {
            this._hitTrue = false;
            this.playLink(null);
         }
      }
      
      override public function playLink(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         this._armature;
         if(JiuZhi1.CurrJiuZhi)
         {
            return;
         }
         if(!this.isWakeUp)
         {
            this.ToPlay(this.properties.properties.aniName_first_hurt || "idle");
            this.isWakeUp = true;
            Enabled = false;
            _loc5_ = int(JiuZhi1.items.length);
            if(_loc5_ < JiuZhi1.items.length + 1)
            {
               JiuZhi1.items.push(this.name);
            }
         }
         else
         {
            SimpleTextLog.getIns().log("this._currTime",this._currTime);
            SimpleTextLog.getIns().log("this._hitTrue",this._hitTrue);
            SimpleTextLog.getIns().log("this._currTime",this._currTime);
            if(!JiuZhi1.CurrJiuZhi)
            {
               JiuZhi1.CurrJiuZhi = this;
            }
            if(this._hitTrue)
            {
               if(isNaN(this._currTime))
               {
                  this._currTime = 0;
               }
               _loc4_ = GameFrame.time - this._currTime;
               _loc6_ = 0;
               while(_loc6_ < this.times.length)
               {
                  _loc2_ = int(this.times[_loc6_]);
                  if(_loc4_ <= _loc2_)
                  {
                     SimpleTextLog.getIns().log("dis",_loc4_,"t=" + _loc2_,"i=" + _loc6_);
                     toTrigger(_loc6_);
                     if(_loc6_ < 2)
                     {
                        this.ToPlay("success");
                        _loc3_ = JiuZhi1.items.indexOf(this.name);
                        EventManager.emit("updateJiHuoIcon",{
                           "ind":_loc3_,
                           "frame":2
                        });
                        if(this.properties.properties.hasOwnProperty("onSuccessEvent"))
                        {
                           EventManager.emit(this.properties.properties.onSuccessEvent);
                        }
                        this.Enabled = false;
                        JiuZhi1.CurrJiuZhi = null;
                        this.isWin = true;
                     }
                     else
                     {
                        this.loop--;
                        trace("this.loop=" + this.loop);
                        if(this.loop <= 0)
                        {
                           this.fail();
                        }
                        else
                        {
                           this.ToPlay("miss");
                        }
                     }
                     break;
                  }
                  _loc6_++;
               }
            }
            else
            {
               this.loop--;
               trace("this.loop=" + this.loop);
               if(this.loop <= 0)
               {
                  this.fail();
               }
               else
               {
                  this.ToPlay("miss");
                  _loc3_ = this.triggers.length - 1;
                  toTrigger(_loc3_);
               }
            }
         }
         this.Enabled = false;
      }
      
      private function toTrigger(param1:int) : void
      {
         var _loc2_:Dictionary = null;
         var _loc13_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:CreateMonsterTrigger = null;
         var _loc14_:Number = NaN;
         var _loc16_:Array = null;
         var _loc6_:int = 0;
         var _loc11_:Vector.<DropVO> = undefined;
         var _loc3_:Object = null;
         var _loc7_:* = undefined;
         var _loc9_:Point = null;
         var _loc15_:DropVO = null;
         var _loc12_:Object = this.triggers[param1] || {};
         var _loc10_:String = _loc12_.name;
         if(_loc10_ == "monster")
         {
            currMonsterTriggers = [];
            _loc2_ = BattleModelManager.getIns().screenMonsterTrigger;
            _loc13_ = _loc12_.value.shift();
            if(!_loc13_)
            {
               throw new Error("找不到 triggers ind=" + param1 + "_loop" + loop);
            }
            for each(var _loc5_:Array in _loc2_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc4_ = _loc5_[_loc8_];
                  if(_loc13_.indexOf(int(_loc4_.properties.properties.id)) > -1)
                  {
                     ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_loc4_);
                     currMonsterTriggers.push(_loc4_);
                  }
                  _loc8_++;
               }
            }
         }
         else if(_loc10_ == "drop")
         {
            _loc14_ = BattleModelManager.getIns().getRandom();
            if(_loc14_ <= _loc12_.ratio)
            {
               _loc16_ = _loc12_.value.shift();
               _loc6_ = 0;
               while(_loc6_ < _loc16_.length)
               {
                  _loc11_ = new Vector.<DropVO>();
                  _loc3_ = _loc16_[_loc6_];
                  _loc7_ = new Vector2D(this.position.x,this.position.y - 200);
                  _loc9_ = this.display.localToGlobal(new Point());
                  _loc15_ = new DropVO();
                  _loc15_.id = _loc3_.item;
                  _loc15_.num = _loc3_.num;
                  _loc11_.push(_loc15_);
                  ApplicationFacade.getInstance().sendNotification("cmdDropItem",{
                     "drops":_loc11_,
                     "pos":_loc7_,
                     "gloPoint":_loc9_,
                     "isBoss":0
                  });
                  _loc6_++;
               }
            }
         }
      }
   }
}

