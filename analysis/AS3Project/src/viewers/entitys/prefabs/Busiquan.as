package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import flash.filters.ColorMatrixFilter;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import modules.ApplicationFacade;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.BattleMap;
   import viewers.entitys.others.EnterAddBuffEntity;
   import viewers.entitys.others.LianHua;
   
   public class Busiquan extends WTrigger
   {
      
      private var triggers:Object;
      
      private var queue:Array = [];
      
      private var buffs:Object;
      
      private var success_condition_buffs:Array;
      
      private var monsterArr:Array;
      
      private var needCheckMonsterDead:Boolean;
      
      private var time1:int = 0;
      
      private var enterBuff:EnterAddBuffEntity;
      
      private var enterBuffTime:int;
      
      private var colorNames:Array;
      
      private var getBuffIds:Array = [];
      
      private var isClear:Boolean;
      
      private var triggerYC:Object;
      
      public function Busiquan(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.triggers = JSON.parse(this.objvo.properties.triggers);
         this.buffs = this.triggers.buffs;
         this.triggerNames = this.triggers.triggerNames;
         this.success_condition_buffs = this.triggers.success_condition_buffs.concat();
         if(!this.triggers.colorNames)
         {
            this.triggers.colorNames = ["bg14"];
         }
         this.colorNames = this.triggers.colorNames.concat();
         this.triggerYC = JSON.parse(this.objvo.properties.triggerYC);
      }
      
      override public function triggerBy(param1:Object) : void
      {
         param1;
         var _loc3_:LianHua = param1 as LianHua;
         var _loc2_:int = int(_loc3_.properties.properties.value);
         this.queue.push(_loc2_);
         this.checkBuff();
      }
      
      private function checkBuff() : void
      {
         var _loc10_:String = null;
         var _loc3_:Number = NaN;
         var _loc11_:Array = null;
         var _loc1_:Boolean = false;
         var _loc9_:int = 0;
         var _loc14_:Object = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc18_:int = 0;
         var _loc13_:TMXLayer = null;
         var _loc12_:Array = null;
         var _loc5_:Array = null;
         var _loc2_:Object = null;
         _loc6_ = null;
         _loc7_ = 0;
         _loc4_ = null;
         var _loc16_:int = 0;
         _loc13_ = null;
         var _loc19_:Boolean = false;
         _loc13_ = null;
         var _loc15_:int = 0;
         if(this.queue.length == 4)
         {
            _loc10_ = this.queue.join();
            _loc3_ = 0;
            _loc1_ = true;
            _loc9_ = 0;
            while(_loc9_ < this.buffs.length)
            {
               _loc14_ = this.buffs[_loc9_];
               _loc6_ = _loc14_.value;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc4_ = _loc6_[_loc7_];
                  if(_loc4_.join() == _loc10_)
                  {
                     _loc3_ = Number(_loc14_.buffId);
                     _loc11_ = _loc14_.color;
                     break;
                  }
                  _loc7_++;
               }
               _loc9_++;
            }
            SimpleTextLog.getIns().log2("qjoin=" + _loc10_);
            SimpleTextLog.getIns().log2("getBuffId=" + _loc3_);
            if(_loc3_ > 0)
            {
               _loc3_;
               _loc8_ = 0;
               while(_loc8_ < this.success_condition_buffs.length)
               {
                  if(this.success_condition_buffs[_loc8_] == _loc3_)
                  {
                     this.getBuffIds.push(_loc3_);
                     break;
                  }
                  _loc8_++;
               }
               SimpleTextLog.getIns().log2("this.getBuffIds.length1=" + this.getBuffIds.length);
               if(this.getBuffIds.length >= 5)
               {
                  _loc1_ = false;
               }
               enterBuff = BattleMap.Ins.map.getEntityByName(this.triggers.buff_name) as EnterAddBuffEntity;
               enterBuffTime = 500;
               this.enterBuff.properties.properties.buffids = _loc3_ + "";
               enterBuff.active = false;
               _loc18_ = 0;
               while(_loc18_ < this.colorNames.length)
               {
                  _loc13_ = this.getBgByName(this.colorNames[_loc18_]);
                  if(_loc13_)
                  {
                     _loc12_ = _loc11_;
                     _loc13_.filters = [new ColorMatrixFilter(_loc12_)];
                  }
                  _loc18_++;
               }
               if(triggerYC)
               {
                  _loc5_ = [];
                  for(var _loc17_:String in triggerYC)
                  {
                     _loc2_ = triggerYC[_loc17_];
                     _loc6_ = _loc2_.value;
                     _loc7_ = 0;
                     while(_loc7_ < _loc6_.length)
                     {
                        _loc4_ = _loc6_[_loc7_];
                        if(_loc4_.join() == _loc10_)
                        {
                           _loc5_.push(_loc17_);
                           break;
                        }
                        _loc7_++;
                     }
                  }
                  _loc16_ = 0;
                  while(_loc16_ < _loc5_.length)
                  {
                     _loc13_ = this.getBgByName(_loc5_[_loc16_]);
                     if(_loc13_)
                     {
                        _loc13_.visible = true;
                     }
                     _loc16_++;
                  }
                  _loc19_ = true;
                  for(_loc17_ in triggerYC)
                  {
                     _loc13_ = this.getBgByName(_loc17_);
                     if(!_loc13_ || !_loc13_.visible)
                     {
                        _loc19_ = false;
                        break;
                     }
                  }
                  if(_loc19_)
                  {
                     _loc15_ = int(this.objvo.properties.gateTriggerID || 1111);
                     BattleMap.Ins.map.findEntityByTriggerID(_loc15_);
                     this.triggerYC = null;
                  }
               }
            }
            if(_loc1_)
            {
               this.createMonster();
            }
            this.queue.length = 0;
         }
      }
      
      private function createMonster() : void
      {
         var _loc1_:CreateMonsterTrigger = null;
         var _loc4_:int = 0;
         var _loc2_:MonsterBirthVO = null;
         var _loc3_:int = 0;
         var _loc5_:Vector.<CreateMonsterTrigger> = BattleMap.Ins.map.getCreateMonsterTriggers();
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_loc5_[_loc4_].name == "createMonster")
            {
               _loc1_ = _loc5_[_loc4_];
               _loc3_ = 0;
               while(_loc3_ < _loc1_.monsterBirths.length)
               {
                  _loc2_ = _loc1_.monsterBirths[_loc3_];
                  _loc2_.lifeTotal = _loc2_.total = _loc2_.total1;
                  _loc2_.createAfterPoint = _loc2_.createAfterPoint1;
                  _loc2_.createAfterPointDealAll1 = _loc2_.createAfterPointDealAll1;
                  if(_loc2_.createAfterAllPointDead1)
                  {
                     _loc2_.properties["createAfterAllPointDead"] = _loc2_.createAfterAllPointDead1;
                  }
                  _loc3_++;
               }
            }
            _loc4_++;
         }
         ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_loc1_);
         this.needCheckMonsterDead = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this.time1 += param1;
         if(this.time1 >= 1000)
         {
            this.time1 -= 1000;
            if(this.needCheckMonsterDead)
            {
               this.checkMonsterDead();
            }
         }
         if(this.enterBuffTime > 0)
         {
            this.enterBuffTime -= param1;
            if(this.enterBuffTime <= 0)
            {
               this.enterBuff.active = true;
            }
         }
      }
      
      private function checkMonsterDead() : void
      {
         var _loc7_:int = 0;
         var _loc2_:CreateMonsterTrigger = null;
         var _loc4_:MonsterBirthVO = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:LianHua = null;
         var _loc8_:Vector.<CreateMonsterTrigger> = BattleModelManager.getIns().getCreateMonsterTrigger();
         var _loc1_:Boolean = true;
         _loc7_ = 0;
         while(_loc7_ < _loc8_.length)
         {
            _loc2_ = _loc8_[_loc7_];
            if(_loc2_.name == "createMonster")
            {
               _loc5_ = 0;
               while(_loc5_ < _loc2_.monsterBirths.length)
               {
                  _loc4_ = _loc2_.monsterBirths[_loc5_];
                  if(_loc4_.lifeTotal > 0)
                  {
                     _loc1_ = false;
                  }
                  _loc5_++;
               }
            }
            _loc7_++;
         }
         if(_loc1_)
         {
            this.needCheckMonsterDead = false;
            _loc6_ = 0;
            while(_loc6_ < this.triggerNames.length)
            {
               _loc3_ = BattleMap.Ins.map.getEntityByName(this.triggerNames[_loc6_]) as LianHua;
               if(_loc3_)
               {
                  _loc3_.Reset();
               }
               _loc6_++;
            }
            SimpleTextLog.getIns().log2("this.getBuffIds.length2=" + this.getBuffIds.length);
            if(this.getBuffIds.length >= 4 && this.isClear == false)
            {
               this.isClear = true;
               ApplicationFacade.getInstance().sendNotification("cmdStageClear");
            }
         }
      }
   }
}

