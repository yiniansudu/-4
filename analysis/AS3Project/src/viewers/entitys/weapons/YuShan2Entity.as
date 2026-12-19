package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.E3013;
   
   public class YuShan2Entity extends MagicWeaponEntity
   {
      
      private var _effect1_1:SkillEntity;
      
      private var _manIn:Vector.<ICollide> = new Vector.<ICollide>();
      
      public function YuShan2Entity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc6_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc3_:PlayerEntity = null;
         super.advanceTime(param1);
         var _loc4_:Vector.<ICollide> = new Vector.<ICollide>();
         if(this.userVo && !this._effect1_1)
         {
            if(this.userVo.campId == 1)
            {
               _loc4_ = BattleModelManager.getIns().getCamp1Att();
            }
            else if(this.userVo.campId == 2)
            {
               _loc4_ = BattleModelManager.getIns().getCamp2Att();
            }
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc2_ = SkillEntity(_loc4_[_loc7_]);
               if(_loc2_ && _loc2_.userVo == this.userVo)
               {
                  this._effect1_1 = _loc2_;
                  break;
               }
               _loc7_++;
            }
         }
         if(this._effect1_1)
         {
            if(this._effect1_1.deleted)
            {
               _manIn.length = 0;
               this._effect1_1 = null;
            }
            else
            {
               if(this.userVo.campId == 1)
               {
                  _loc6_ = BattleModelManager.getIns().getCamp2();
                  _loc6_ = _loc6_.concat(BattleModelManager.getIns().getCamp3());
               }
               else if(this.userVo.campId == 2)
               {
                  _loc6_ = BattleModelManager.getIns().getCamp1();
                  _loc6_ = _loc6_.concat(BattleModelManager.getIns().getCamp3());
               }
               else if(this.userVo.campId == 3)
               {
                  _loc6_ = BattleModelManager.getIns().getCamp1();
                  _loc6_ = _loc6_.concat(BattleModelManager.getIns().getCamp2());
               }
               _loc5_ = 0;
               while(_loc5_ < _loc6_.length)
               {
                  _loc3_ = _loc6_[_loc5_] as PlayerEntity;
                  if(_loc3_.userVo)
                  {
                     if(_loc3_.manConfigVo)
                     {
                        if(!(_loc3_ is E3013))
                        {
                           if(!(_loc3_.isDie || _loc3_.deleted))
                           {
                              if(_manIn.indexOf(_loc6_[_loc5_]) == -1 && _loc3_ && this.inRec(_loc3_))
                              {
                                 BuffModelManager.getIns().createBuff([17001701],[],1,_loc3_.userVo,this.userVo);
                                 _manIn.push(_loc6_[_loc5_]);
                              }
                           }
                        }
                     }
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      private function inRec(param1:PlayerEntity) : Boolean
      {
         var _loc2_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc3_:Boolean = false;
         try
         {
            _loc2_ = new Rectangle(this._effect1_1.position.x - 273.5,this._effect1_1.position.y - 245,547,314);
            _loc4_ = new Rectangle(param1.getHitBox().x,getHitBox().y,getHitBox().width,getHitBox().height);
            if(_loc2_.intersects(_loc4_))
            {
               _loc3_ = true;
            }
         }
         catch(error:Error)
         {
         }
         return _loc3_;
      }
   }
}

