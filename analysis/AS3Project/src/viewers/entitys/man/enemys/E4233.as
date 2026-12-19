package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.display.DisplayObjectContainer;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.ImageEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class E4233 extends MonsterEntity
   {
      
      private var skill5Cfg:Object;
      
      private var tip:Entity;
      
      private var _currItems:Array;
      
      public function E4233()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.skill5Cfg = this.userVo.configVo.param2.logic.skill5;
         }
         tip = BattleMap.Ins.map.getEntityByName("tip") as ImageEntity;
         if(tip)
         {
            tip.active = false;
         }
      }
      
      private function hideTip() : void
      {
         if(tip)
         {
            tip.active = false;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_currItems)
         {
            var _loc2_:int = 1;
            var _loc3_:Number = _currItems[_loc2_] - param1;
            _currItems[_loc2_] = _loc3_;
            if(_currItems[1] <= 0)
            {
               _currItems[0].active = false;
               _currItems = null;
               hideTip();
            }
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc2_:int = 1332224;
         param1.shapes.at(0).filter.collisionMask = _loc2_;
         param1.shapes.at(1).filter.collisionMask = _loc2_;
         super.setPhysicsBody(param1);
      }
      
      override protected function skill5() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WTrigger = null;
         super.skill5();
         if(this.skill5Cfg && this.skill5Cfg.showItems)
         {
            _loc2_ = 0;
            while(_loc2_ < this.skill5Cfg.showItems.length)
            {
               _loc1_ = Prefab.getObjByName(this.skill5Cfg.showItems[_loc2_]);
               if(_loc1_)
               {
                  _loc1_.active = true;
                  _currItems = [_loc1_,this.skill5Cfg.showItems[_loc2_ + 1]];
                  if(tip)
                  {
                     tip.active = true;
                  }
               }
               _loc2_ += 2;
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc16_:DisplayObjectContainer = null;
         var _loc15_:int = 0;
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_5")
         {
            try
            {
               _loc16_ = this.display.parent;
               _loc15_ = _loc16_.getChildIndex(this.display);
               _loc16_.addChildAt(_loc14_.display,_loc15_);
            }
            catch(error:Error)
            {
            }
         }
         return _loc14_;
      }
      
      override public function destory() : void
      {
         if(tip)
         {
            tip.destory();
            tip = null;
         }
         super.destory();
      }
   }
}

