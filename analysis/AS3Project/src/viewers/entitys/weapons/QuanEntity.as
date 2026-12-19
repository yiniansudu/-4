package viewers.entitys.weapons
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.players.ItemVo;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.enemys.E3027;
   
   public class QuanEntity extends MagicWeaponEntity
   {
      
      private var _rec:Rectangle;
      
      private var _mans:Vector.<RoleEntity> = new Vector.<RoleEntity>();
      
      private var pos:Vector2D;
      
      private var skc:SkillConfigVO;
      
      public function QuanEntity()
      {
         super();
      }
      
      override protected function onSkill() : void
      {
         var _loc4_:ItemVo = null;
         if(this._master)
         {
            pos = this._master.position.clone();
         }
         else
         {
            pos = this.position.clone();
         }
         skc = _skillConfigVo.clone();
         var _loc1_:Number = skc.shootTime;
         try
         {
            _loc4_ = userVo.equipments.amulet;
            _loc1_ += _loc4_.level * 200;
         }
         catch(error:Error)
         {
         }
         skc.shootTime = _loc1_;
         _skillEntity = addSKillEntity("effect1_2",skc,pos,false,0,1,2,2,this.layerIndex,null);
         var _loc3_:Vector.<Texture> = this.assetDict["ac"]["effect1_1"];
         var _loc2_:Number = _loc3_[0].bd.width;
         var _loc5_:Number = _loc3_[0].bd.height;
         _rec = new Rectangle(_skillEntity.position.x - _loc2_ / 2,_skillEntity.position.y - _loc5_,_loc2_,_loc5_);
         GameFrame.juggler.delayCall(addeff1,198);
      }
      
      private function addeff1() : void
      {
         _skillEntity = addSKillEntity("effect1_1",skc,pos,true,this.userVo.campId,1,2,2,this.layerIndex,null);
      }
      
      override public function destory() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _mans.length)
         {
            _mans[_loc1_].userVo.isWuDi = false;
            _loc1_++;
         }
         super.destory();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc4_:RoleEntity = null;
         var _loc3_:int = 0;
         super.advanceTime(param1);
         if(_skillEntity && _skillEntity.deleted == false)
         {
            if(this.userVo.campId == 1)
            {
               _loc2_ = BattleModelManager.getIns().getCamp1();
            }
            else
            {
               _loc2_ = BattleModelManager.getIns().getCamp2();
            }
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc2_.length)
               {
                  _loc4_ = _loc2_[_loc5_] as RoleEntity;
                  if(!(_loc4_ is E3027))
                  {
                     if(!(!_loc4_ || _loc4_.isDie || _loc4_.deleted))
                     {
                        if(_loc4_ && _rec)
                        {
                           if(!_loc4_.userVo.isNoTrue1)
                           {
                              if(_rec.intersects(new Rectangle(_loc4_.position.x - 15,_loc4_.position.y - 100 + 25,30,50)))
                              {
                                 _loc4_.userVo.isWuDi = true;
                                 if(_mans.indexOf(_loc4_) == -1)
                                 {
                                    _mans.push(_loc4_);
                                 }
                              }
                              else
                              {
                                 _loc4_.userVo.isWuDi = false;
                                 if(_mans.indexOf(_loc4_) > -1)
                                 {
                                    _mans.splice(_mans.indexOf(_loc4_),1);
                                 }
                              }
                           }
                        }
                     }
                  }
                  _loc5_++;
               }
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _mans.length)
            {
               _mans[_loc3_].userVo.isWuDi = false;
               _loc3_++;
            }
         }
      }
   }
}

