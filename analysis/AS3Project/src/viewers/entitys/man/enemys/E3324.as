package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.ManModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3324 extends E3063
   {
      
      protected var _sons:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _laindex:int = 4;
      
      public function E3324()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         try
         {
            _loc3_ = 0;
            while(_loc3_ < _sons.length)
            {
               if(_sons[_loc3_])
               {
                  if(_sons[_loc3_].isDie)
                  {
                     _sons[_loc3_] = null;
                  }
                  else
                  {
                     _sons[_loc3_].nowAnimation.scaleX = this.direction;
                     _sons[_loc3_].display.x = this.display.x;
                     _sons[_loc3_].display.y = this.display.y;
                  }
               }
               _loc3_++;
            }
         }
         catch(error:Error)
         {
         }
         var _loc2_:Boolean = false;
         if(this.userVo.hp / this.userVo.hpMax <= 0.66 && _sons.length == 3)
         {
            _loc2_ = true;
         }
         else if(this.userVo.hp / this.userVo.hpMax <= 0.33 && _sons.length == 2)
         {
            _loc2_ = true;
         }
         if(_loc2_)
         {
            _sons[0].goToDieNoKillBySelf();
            _sons.shift();
         }
         super.advanceTime(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         createSon();
      }
      
      private function createSon() : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:MonsterConfigVO = null;
         var _loc1_:UserVO = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Array = getSons();
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = int(_loc2_[_loc6_]);
            _loc4_ = ManModelManager.getIns().getManById(_loc3_,"monster") as MonsterConfigVO;
            _loc4_.classType = 3325;
            _loc4_.clone();
            _loc1_ = UserVO.buildFrom(_loc4_);
            _loc1_.type = _loc4_.getType();
            _loc1_.charID = _loc4_.id;
            _loc1_.configVo = _loc4_;
            _loc1_.campId = this.userVo.campId;
            _loc5_ = this.position.clone();
            ApplicationFacade.getInstance().sendNotification("addMonster",{
               "userVo":_loc1_,
               "pos":_loc5_,
               "birthId":1,
               "parent":this
            });
            _loc6_++;
         }
      }
      
      override public function updateDisplay() : void
      {
         var _loc1_:int = 0;
         super.updateDisplay();
         try
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               if(_sons[_loc1_])
               {
                  if(_sons[_loc1_].isDie)
                  {
                     _sons[_loc1_] = null;
                  }
                  else
                  {
                     _sons[_loc1_].nowAnimation.scaleX = this.direction;
                     _sons[_loc1_].display.x = this.display.x;
                     _sons[_loc1_].display.y = this.display.y;
                  }
               }
               _loc1_++;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      protected function getSons() : Array
      {
         return [3325,3326,3327];
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
         if(param1 is E3325)
         {
            param1.setLayerIndex(_laindex);
            _sons.push(param1);
            _laindex = _laindex + 1;
            param1.nowAnimation.scaleX = this.direction;
            param1.display.x = this.display.x;
            param1.display.y = this.display.y;
         }
      }
      
      public function getSonIndex() : Entity
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_] && _sons[_loc1_].isDie == false)
            {
               return _sons[_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
      
      override public function setToDie() : void
      {
         var _loc1_:int = 0;
         if(_sons)
         {
            _loc1_ = 0;
            while(_loc1_ < _sons.length)
            {
               if(_sons[_loc1_] && _sons[_loc1_].isDie == false)
               {
                  _sons[_loc1_].goToDieNoKillBySelf();
               }
               _loc1_++;
            }
            _sons.length = 0;
         }
         oldsetToDie();
      }
      
      override protected function hide(param1:Number) : void
      {
      }
      
      override public function toDie() : void
      {
         super.toDie();
      }
   }
}

