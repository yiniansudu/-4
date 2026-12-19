package viewers.container.uis
{
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.ResourceVO;
   import models.vo.pet.PetInfoVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetInTrainMainViewerMediator extends Mediator
   {
      
      public static const NAME:String = "PetInTrainMainViewerMediator";
      
      public static const UPDATE_GO_BATTLE_PETS:String = "updateGoBattlePets";
      
      public function PetInTrainMainViewerMediator(param1:Object)
      {
         super("PetInTrainMainViewerMediator",param1);
      }
      
      public function get Mc() : PetInTrainMainViewer
      {
         return viewComponent as PetInTrainMainViewer;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("updateGoBattlePets" === _loc2_)
         {
            Mc.updatePetIcon(param1.getBody() as Array);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ResourceVO = null;
         super.onRegister();
         var _loc1_:Vector.<PetInfoVo> = UserModelManager.getIns().getCurretPlayerInfo().petListVo.petInfoVos.concat();
         var _loc4_:Array = [];
         var _loc7_:Array = RecordNewManager.getIns().petTrain;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               if(_loc7_[_loc6_] == _loc1_[_loc5_].petItemVo.entityId)
               {
                  _loc3_ = _loc1_[_loc5_].petConfigVo.resourcesId;
                  _loc2_ = ResourceManager.getIns().getResourcesByID(_loc3_);
                  _loc4_.push({
                     "frame":_loc2_.frame,
                     "lev":_loc1_[_loc5_].petConfigVo.level
                  });
               }
               _loc5_++;
            }
            _loc6_++;
         }
         _loc1_.length = 0;
         _loc1_ = null;
         facade.sendNotification("updateGoBattlePets",_loc4_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["updateGoBattlePets"];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.Mc.destroy();
      }
   }
}

