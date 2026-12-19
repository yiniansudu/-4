package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class E4163 extends MonsterEntity
   {
      
      private var _son4164s:Array;
      
      private var skill5cfg:Object;
      
      private var _followOffset:Array;
      
      private var currBuffStayTime:int;
      
      private var effect1_:SkillEntity;
      
      private var effect1s_:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      private var _sons:Array;
      
      public function E4163()
      {
         super();
         _sons = [];
         _son4164s = [];
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill5cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
         }
         if(!this.skill5cfg)
         {
            this.skill5cfg = {
               "points_4164":[[-222,0],[222,0],[0,222]],
               "buffPrefabName":"跟随自身移动的范围buff框",
               "buffStayTime":3000
            };
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:WTrigger = null;
         var _loc2_:SkillEntity = null;
         super.advanceTime(param1);
         if(currBuffStayTime > 0)
         {
            currBuffStayTime -= param1;
            _loc3_ = Prefab.getObjByName(skill5cfg.buffPrefabName);
            if(_loc3_)
            {
               _loc3_.Rigid.setPosition(this.position.x,this.position.y);
               if(currBuffStayTime <= 0)
               {
                  _loc3_.Rigid.setPosition(-999,0);
               }
            }
         }
         if(effect1s_.length > 0)
         {
            _loc2_ = effect1s_[0];
            if(_loc2_ && _loc2_.deleted)
            {
               if(this.body)
               {
                  this.bodyPosition.setxy(_loc2_.position.x,_loc2_.position.y);
               }
               effect1s_.shift();
            }
         }
      }
      
      override protected function skill5() : void
      {
         var _loc1_:E4164 = null;
         super.skill5();
         while(_son4164s.length > 0)
         {
            _loc1_ = _son4164s.shift();
            _loc1_.goToDieNoKillBySelf();
         }
         currBuffStayTime = this.skill5cfg.buffStayTime;
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:Array = null;
         super.addSon(param1);
         var _loc3_:E4164 = param1 as E4164;
         if(_loc3_)
         {
            _son4164s.push(_loc3_);
            if(!_followOffset || _followOffset.length == 0)
            {
               _followOffset = this.skill5cfg.points_4164.concat();
            }
            _loc2_ = _followOffset.shift();
            _loc3_.Follow(this,new Point(_loc2_[0],_loc2_[1]));
         }
         _sons.push(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_1" || param1 == "effect1_2" || param1 == "effect1_3")
         {
            effect1_ = _loc14_;
            effect1s_.push(_loc14_);
         }
         return _loc14_;
      }
      
      override public function destory() : void
      {
         var _loc1_:* = undefined;
         super.destory();
         while(_sons && _sons.length > 0)
         {
            _loc1_ = _sons.shift();
            _loc1_.goToDieNoKillBySelf();
         }
         if(_son4164s)
         {
            _son4164s.length = 0;
         }
         effect1s_.length = 0;
      }
   }
}

