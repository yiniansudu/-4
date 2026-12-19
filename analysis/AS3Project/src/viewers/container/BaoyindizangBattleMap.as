package viewers.container
{
   import com.ywxgame.models.manager.EventManager;
   import flash.events.Event;
   import models.managers.BuffModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class BaoyindizangBattleMap extends BattleMap
   {
      
      private var _petUserVos:Vector.<PetUserVO>;
      
      private var pet_buffs:Array;
      
      public function BaoyindizangBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         EventManager.on("on_pet_buffs",this.on_pet_buffs);
         super.onMapComplete(param1);
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
         super.addNewPet(param1);
      }
      
      private function on_pet_buffs(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         this.pet_buffs = param1;
         EventManager.off("on_pet_buffs",this.on_pet_buffs);
         if(_petUserVos)
         {
            _loc3_ = 0;
            while(_loc3_ < _petUserVos.length)
            {
               _loc2_ = _petUserVos[_loc3_];
               BuffModelManager.getIns().createBuff(param1,[],1,_loc2_);
               _loc3_++;
            }
         }
      }
      
      override protected function onCreatePet(param1:MonsterEntity, param2:UserVO) : void
      {
         if(!_petUserVos)
         {
            _petUserVos = new Vector.<PetUserVO>();
         }
         super.onCreatePet(param1,param2);
         this._petUserVos.push(param2);
         if(this.pet_buffs)
         {
            BuffModelManager.getIns().createBuff(pet_buffs,[],1,param2);
         }
      }
      
      override public function destroy() : void
      {
         EventManager.off("on_pet_buffs",this.on_pet_buffs);
         super.destroy();
      }
   }
}

