package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3878 extends MonsterEntity
   {
      
      private var bg12ShowTime:int;
      
      private var currBg12ShowTime:int;
      
      private var huabanSpeed:Array;
      
      private var huabanSpeed_dt:Array;
      
      private var huabanMcs:Array = [];
      
      private var huabanClass:Array;
      
      private var buff_to_noCamp1s:Array;
      
      private var release_time:int;
      
      private var release_skillId:int;
      
      private var begin_release_time:int;
      
      private var skill5Cd:int;
      
      private var buff_to_noCamp1sTime:int;
      
      private var huabanStays:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var _lastHuaTime:int = 0;
      
      public function E3878()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.bg12ShowTime = this.userVo.configVo.param2.skill5.bg12ShowTime;
               this.huabanSpeed = this.userVo.configVo.param2.skill5.huabanSpeed;
               this.huabanSpeed_dt = this.userVo.configVo.param2.skill5.huabanSpeed_dt;
               this.buff_to_noCamp1s = this.userVo.configVo.param2.skill5.buff_to_noCamp1s;
               this.release_time = this.userVo.configVo.param2.skill5.release_time;
               this.release_skillId = this.userVo.configVo.param2.skill5.release_skillId;
               this.begin_release_time = this.userVo.configVo.param2.skill5.begin_release_time;
            }
         }
         catch(error:Error)
         {
         }
         if(this.bg12ShowTime < 1)
         {
            this.bg12ShowTime = 10000;
         }
         if(this.release_time < 1)
         {
            this.release_time = 25000;
         }
         if(this.release_skillId < 1)
         {
            this.release_skillId = 2187110;
         }
         if(this.begin_release_time < 1)
         {
            this.begin_release_time = 10000;
         }
         if(!this.buff_to_noCamp1s)
         {
            this.buff_to_noCamp1s = [];
         }
         if(!huabanSpeed)
         {
            huabanSpeed = [0,200];
            huabanSpeed_dt = [0,50];
         }
         this.skill5Cd = this.begin_release_time;
      }
      
      private function ttt() : void
      {
         showBg12(true);
         this.currBg12ShowTime = this.bg12ShowTime;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:PlayerEntity = null;
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         super.advanceTime(param1);
         if(this.skill5Cd > 0)
         {
            this.skill5Cd -= param1;
            if(this.skill5Cd <= 0)
            {
               this.skill5Cd += this.release_time;
               this.releaseSkill5();
            }
         }
         if(this.currBg12ShowTime > 0)
         {
            currBg12ShowTime -= param1;
            createPiaoHua();
            if(currBg12ShowTime <= 0)
            {
               this.showBg12(false);
            }
            if(buff_to_noCamp1sTime > 0)
            {
               buff_to_noCamp1sTime -= param1;
               if(buff_to_noCamp1sTime <= 0)
               {
                  _loc2_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
                  _loc6_ = 0;
                  while(_loc6_ < _loc2_.length)
                  {
                     _loc4_ = _loc2_[_loc6_];
                     if(_loc4_)
                     {
                        BuffModelManager.getIns().createBuff(this.buff_to_noCamp1s,[],1,_loc4_.userVo);
                     }
                     _loc6_++;
                  }
                  buff_to_noCamp1sTime += 1000;
               }
            }
         }
         if(huabanMcs.length > 0)
         {
            _loc5_ = huabanMcs.length - 1;
            while(_loc5_ >= 0)
            {
               _loc3_ = huabanMcs[_loc5_];
               if(_loc3_.y >= BattleModelManager.getIns().levelInfo.height || _loc3_.x >= BattleModelManager.getIns().levelInfo.width + 100)
               {
                  huabanStays.push(_loc3_);
                  huabanMcs.splice(_loc5_,1);
                  _loc3_.visible = false;
               }
               else
               {
                  _loc3_.x += _loc3_["speed"].x * (param1 / 1000);
                  _loc3_.y += _loc3_["speed"].y * (param1 / 1000);
               }
               _loc5_--;
            }
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
      }
      
      private function releaseSkill5() : void
      {
         var _loc1_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(this.release_skillId);
         createMyBuffBySkillConfigVo(_loc1_);
         showBg12(true);
         this.currBg12ShowTime = this.bg12ShowTime;
         this.buff_to_noCamp1sTime = 1000;
      }
      
      private function loop(param1:MovieClip, param2:Boolean) : void
      {
         var _loc6_:Vector2D = new Vector2D(Math.random() * (this.screenRange.width - 100) - 100,Math.random() * 200);
         if(!param2)
         {
            _loc6_.y = -100 + Math.random() * 100;
         }
         param1.x = _loc6_.x;
         param1.y = _loc6_.y;
         var _loc4_:Number = 80 - Math.random() * 30;
         var _loc5_:Number = Math.random() * this.huabanSpeed_dt[1] + this.huabanSpeed[1];
         var _loc3_:Vector2D = new Vector2D(_loc5_,0);
         _loc3_.angle = _loc4_ / 180 * 3.141592653589793;
         param1["speed"] = _loc3_;
         param1.rotation = _loc4_;
      }
      
      private function createPiaoHua() : void
      {
         var _loc3_:Class = null;
         var _loc5_:Class = null;
         var _loc6_:Class = null;
         var _loc4_:MovieClip = null;
         var _loc2_:Class = null;
         var _loc7_:TMXLayer = null;
         if(GameFrame.time - _lastHuaTime < 400)
         {
            return;
         }
         _lastHuaTime = GameFrame.time;
         var _loc8_:Array = [100,200,300,400,500,600,700,800,900,1000,1100];
         var _loc1_:String = ".swf";
         var _loc9_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + _loc1_);
         if(!this.huabanClass)
         {
            _loc3_ = AssetManager.getIns().getAsset(_loc9_).loaderInfo.applicationDomain.getDefinition("huaban1") as Class;
            _loc5_ = AssetManager.getIns().getAsset(_loc9_).loaderInfo.applicationDomain.getDefinition("huaban2") as Class;
            _loc6_ = AssetManager.getIns().getAsset(_loc9_).loaderInfo.applicationDomain.getDefinition("huaban3") as Class;
            this.huabanClass = [_loc3_,_loc5_,_loc6_];
         }
         if(this.huabanStays.length > 1)
         {
            _loc4_ = this.huabanStays.shift();
            _loc4_.visible = true;
         }
         else
         {
            _loc2_ = this.huabanClass[int(Math.random() * 3)];
            _loc4_ = new _loc2_();
            _loc4_.cacheAsBitmap = true;
            _loc4_.mouseChildren = _loc4_.mouseEnabled = false;
            _loc7_ = getBgByName("huaban");
            if(_loc7_)
            {
               _loc7_.addChild(_loc4_);
            }
         }
         this.huabanMcs.push(_loc4_);
         loop(_loc4_,true);
      }
      
      private function showBg12(param1:Boolean) : void
      {
         var _loc2_:TMXLayer = getBgByName("bg11");
         if(_loc2_)
         {
            _loc2_.visible = !param1;
         }
         _loc2_ = getBgByName("bg12");
         if(_loc2_)
         {
            _loc2_.visible = param1;
         }
      }
      
      public function getBgByName(param1:String) : TMXLayer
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
   }
}

