package modules.petNpcTrain.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.ResourceVO;
   import models.vo.pet.PetInfoVo;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetPkLayoutMediator extends Mediator
   {
      
      private var _viewer:PetPkLayoutView;
      
      private var container:Sprite;
      
      public function PetPkLayoutMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetPkLayoutView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_qd").addEventListener("click",onClick);
         _viewer.getBtn("btn_gx").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.saveClientStore",{
            "key":"petTrain",
            "value":RecordNewManager.getIns().petTrain
         });
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Vector.<PetInfoVo> = undefined;
         var _loc6_:Array = null;
         var _loc11_:Array = null;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc7_:Array = null;
         var _loc9_:RequestVO = null;
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc3_.name)
         {
            case "btn_close":
            case "btn_qd":
               onSendMessage(null);
               facade.sendNotification("UPDATE_FIGHT");
               facade.sendNotification(Const.CLOSE_MODULE);
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().petListVo.petInfoVos.concat();
               _loc6_ = [];
               _loc11_ = RecordNewManager.getIns().petTrain;
               _loc10_ = 0;
               while(_loc10_ < _loc11_.length)
               {
                  _loc8_ = 0;
                  while(_loc8_ < _loc2_.length)
                  {
                     if(_loc11_[_loc10_] == _loc2_[_loc8_].petItemVo.entityId)
                     {
                        _loc5_ = _loc2_[_loc8_].petConfigVo.resourcesId;
                        _loc4_ = ResourceManager.getIns().getResourcesByID(_loc5_);
                        _loc6_.push({
                           "frame":_loc4_.frame,
                           "lev":_loc2_[_loc8_].petConfigVo.level
                        });
                     }
                     _loc8_++;
                  }
                  _loc10_++;
               }
               _loc2_.length = 0;
               _loc2_ = null;
               facade.sendNotification("updateGoBattlePets",_loc6_);
               break;
            case "btn_gx":
               _loc7_ = PetPkModelManager.getIns().entityIds;
               if(_loc7_.length < 3)
               {
                  CreateComponent.createAutoWarnBar("需要有3只宠物上阵才能更新");
                  return;
               }
               _loc9_ = new RequestVO(PetPkModelManager.ARENA_UPDATE_FIGHT,{"eIdArray":_loc7_},backUpdateFightFunction);
               facade.sendNotification("cmdRequestServer",_loc9_);
         }
      }
      
      private function backUpdateFightFunction(param1:Object) : void
      {
         facade.sendNotification("UPDATE_FIGHT");
         _viewer.removeFromParent();
         CreateComponent.createAutoWarnBar("战力更新成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PET_LAYOUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PET_LAYOUT" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

