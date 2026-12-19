package viewers.container.uis
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.UserVO;
   import models.vo.pet.PetInfoVo;
   import modules.backPack.model.BackpackModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RoleInfoViewerMediator extends Mediator
   {
      
      public static const NAME1:String = "RoleInfoViewerMediator1";
      
      public static const NAME2:String = "RoleInfoViewerMediator2";
      
      public function RoleInfoViewerMediator(param1:String, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      protected function onAddTOStage(param1:Event) : void
      {
      }
      
      protected function onBtnReviveClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         SimpleTextLog.getIns().log2("VipModelManager.getIns().resurrectionNum=" + VipModelManager.getIns().resurrectionNum);
         if(VipModelManager.getIns().resurrectionNum > 0 && BattleModelManager.getIns().levelInfo.freeResurrection)
         {
            _loc2_ = true;
         }
         else
         {
            _loc2_ = false;
         }
         SimpleTextLog.getIns().log2("isVip=" + _loc2_);
         if(!_loc2_)
         {
            if(BackpackModelManager.getIns().resurrectionItemNum < 1)
            {
               facade.sendNotification("CMD_CREATE_RESURRECTION",{
                  "pNum":getview().p,
                  "num":1,
                  "useMoney":true
               });
               return;
            }
         }
         facade.sendNotification("CMD_REVIVE_PLAYER",{
            "pNum":getview().p,
            "vip":_loc2_
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","nfChangeRole","nfGoToTown","nfUpdateHorseList","nfAddBuff","nfDelBuff","NF_REFRESH_PET_EXP","NF_RELEASE_LUOBO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               updateInfo(param1.getBody() as UserVO);
               break;
            case "nfChangeRole":
               _loc2_ = param1.getBody() as UserVO;
               if(_loc2_.ps == getview().p)
               {
                  _loc3_ = "roleInfo";
                  if(_loc2_.type == ManType.HORSE)
                  {
                     _loc3_ = "horseInfo";
                  }
                  getview().change(_loc3_);
                  getview().getBtnRevive().addEventListener("click",onBtnReviveClick);
                  updateInfo(_loc2_);
               }
               break;
            case "nfUpdateHorseList":
               _loc2_ = param1.getBody().uvo as UserVO;
               _loc4_ = Boolean(param1.getBody().hashorse);
               if(_loc2_.ps == getview().p)
               {
                  getview().updateHorse(_loc2_,_loc4_);
               }
               break;
            case "nfAddBuff":
               getview().addBuff(param1.getBody());
               break;
            case "nfDelBuff":
               getview().delBuff(param1.getBody());
               break;
            case "NF_REFRESH_PET_EXP":
               try
               {
                  getview().refreshPetExp(param1.getBody());
               }
               catch(error:Error)
               {
                  trace("x",error);
               }
               break;
            case "NF_RELEASE_LUOBO":
               getview().releaseLuobo(param1.getBody() as UserVO);
         }
      }
      
      private function updateInfo(param1:UserVO) : void
      {
         var _loc2_:PetInfoVo = null;
         if(!param1)
         {
            return;
         }
         if(param1.userId != UserModelManager.getIns().playerUserVo1.userId)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isFixed())
         {
            if(param1.isFixed == false)
            {
               return;
            }
         }
         if(param1.type == "role" || param1.type == ManType.HORSE)
         {
            if(getMediatorName() != "RoleInfoViewerMediator" + param1.ps)
            {
               return;
            }
            if(param1.hp >= param1.hpMax)
            {
               param1;
            }
            getview().update(param1);
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentPet(param1.ps);
            if(_loc2_)
            {
               if(param1.type == ManType.HORSE)
               {
                  getview().updatePet(param1.parent.currentPet);
               }
               else
               {
                  param1 = param1.getCurrentUVO();
                  getview().updatePet(param1.currentPet);
               }
            }
            else
            {
               getview().updatePet(null);
            }
         }
      }
      
      public function getview() : RoleInfoViewer
      {
         return getViewComponent() as RoleInfoViewer;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

