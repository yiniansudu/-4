package models.skills
{
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import models.constants.ManType;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillRangeBuff extends SkillControl
   {
      
      private var shooted:Boolean;
      
      private var pos:Vector2D;
      
      private var _rigid:RigidBody;
      
      protected var _enters:Array = [];
      
      private var campId:int;
      
      private var exitRemoveBuff:Boolean;
      
      public function SkillRangeBuff(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      public function get rigid() : RigidBody
      {
         return _rigid;
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         super.doAdvanceTime(param1);
         if(!shooted)
         {
            shooted = true;
            if(this.cfg.syncAcState == 1 && this.man && this.currManActionState != this.man.currentActionState)
            {
               this.flagDel();
               return;
            }
            onShoot();
         }
      }
      
      private function onShoot() : void
      {
         this.campId = this.man.userVo.campId;
         this.pos = this.man.position.clone();
         this.exitRemoveBuff = cfg.exitRemoveBuff;
         if(this.cfg.locateTarget > 0)
         {
            this.pos = getLocalPosition();
         }
         else
         {
            this.pos.x += this.man.direction * this.cfg.x;
            this.pos.y += this.cfg.y;
         }
         this.init();
      }
      
      protected function init() : void
      {
         var _loc1_:Vector2D = this.pos;
         _rigid = new RigidBody("st",_loc1_);
         _rigid.addBoxCollider(0,0,cfg.cfg.width || 1,cfg.cfg.height || 1);
         _rigid.setSensor(true,1,-1);
         _rigid.Awake();
         var _loc2_:Boolean = true;
         var _loc3_:BodyUserData = _rigid.body.userData.data;
         _loc3_.gameObject = this;
      }
      
      protected function onEnter(param1:BodyUserData) : void
      {
         var _loc2_:ManEntity = param1.entity as ManEntity;
         if(_loc2_.userVo.campId == campId && this.cfg.cfg.buff1)
         {
            BuffModelManager.getIns().createBuff(this.cfg.cfg.buff1,[],1,_loc2_.userVo);
         }
         else if(_loc2_.userVo.campId != campId && this.cfg.cfg.buff2)
         {
            BuffModelManager.getIns().createBuff(this.cfg.cfg.buff2,[],1,_loc2_.userVo);
         }
      }
      
      protected function onExit(param1:BodyUserData) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         _loc2_ = null;
         _loc4_ = 0;
         var _loc3_:ManEntity = param1.entity as ManEntity;
         if(exitRemoveBuff)
         {
            if(_loc3_.userVo.campId == campId && this.cfg.cfg.buff1)
            {
               _loc2_ = this.cfg.cfg.buff1 || [];
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  BuffModelManager.getIns().delByconfigId(_loc3_.userVo.entitieId,_loc2_[_loc4_]);
                  _loc4_++;
               }
            }
            else if(_loc3_.userVo.campId != campId && this.cfg.cfg.buff2)
            {
               _loc2_ = this.cfg.cfg.buff2 || [];
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  BuffModelManager.getIns().delByconfigId(_loc3_.userVo.entitieId,_loc2_[_loc4_]);
                  _loc4_++;
               }
            }
         }
      }
      
      public function OnSensorEnter2(param1:BodyUserData, param2:Object) : void
      {
      }
      
      public function OnSensorEnter(param1:BodyUserData) : void
      {
         EventManager.emit("OnSensorEnter_SkillRange",param1);
         var _loc2_:ManEntity = param1.entity as ManEntity;
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.getType() == "role" || _loc2_.getType() == "monster" || _loc2_.getType() == ManType.HORSE || _loc2_.getType() == "pet")
         {
            if(_loc2_ && _loc2_.userVo)
            {
               this._enters.push(param1);
               onEnter(param1);
            }
         }
      }
      
      public function OnSensorExit(param1:Object) : void
      {
         var _loc2_:int = this._enters.indexOf(param1);
         if(_loc2_ > -1)
         {
            onExit(param1 as BodyUserData);
            this._enters.splice(_loc2_,1);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this._rigid)
         {
            this._rigid.Destroy();
            this._rigid = null;
         }
      }
   }
}

