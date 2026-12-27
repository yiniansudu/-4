package controllers
{
   import models.configs.CommonConfig;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdateBackpackCmd extends SimpleCommand
   {
      
      public function UpdateBackpackCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:ItemVo = null;
         var _loc5_:String = null;
         var _loc6_:Boolean = false;
         var _loc2_:ItemVo = null;
         "CMD_UPDATE_BACKPACK";
         var _loc3_:UpdateVo = param1.getBody() as UpdateVo;
         switch(_loc3_.type)
         {
            case 0:
               if(_loc3_.itemVo)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc3_.itemVo);
                  if(int(_loc3_.itemVo.id / 100000000) == 6)
                     facade.sendNotification("UPDATE_WING_BAG");
               }
               else
               {
                  UserModelManager.getIns().getCurretPlayerInfo().addBagItemById(_loc3_.itemId,_loc3_.num);
               }
               break;
            case 1:
               if(_loc3_.entityId == null)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc3_.itemId,_loc3_.num);
               }
               else
               {
                  UserModelManager.getIns().getCurretPlayerInfo().removeBagByEntityId(_loc3_.entityId);
               }
               break;
            case 2:
               facade.sendNotification("CMD_PROPLIST_COLLECT",{
                  "itemId":_loc3_.itemId,
                  "count":_loc3_.num
               },"USE_PROPLIST");
               UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc3_.itemId,_loc3_.num);
               break;
            case 3:
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().removeBagByEntityId(_loc3_.entityId);
               _loc5_ = ItemVoManager.getIns().getPropPart(_loc4_.id);
               _loc6_ = UserModelManager.getIns().getCurretPlayerInfo().hasBodyByPart(_loc5_,_loc3_.pNum);
               if(_loc6_)
               {
                  _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().removeBodyByPart(_loc5_,_loc3_.pNum);
                  _loc2_.data = null;
                  UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc2_);
               }
               BuffSceneManager.getIns().clearSuit();
               UserModelManager.getIns().getCurretPlayerInfo().addBodyItemByVo(_loc4_,_loc3_.pNum);
               changePlayerInfo(_loc3_.pNum,_loc4_.id);
               BuffSceneManager.getIns().addSuitAttribute(0);
               break;
            case 4:
               BuffSceneManager.getIns().clearSuit();
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().removeBodyById(_loc3_.itemId,_loc3_.pNum);
               UserModelManager.getIns().getCurretPlayerInfo().addBagItemByVo(_loc4_);
               _loc4_.data = null;
               changePlayerInfo(_loc3_.pNum,_loc4_.id);
               BuffSceneManager.getIns().addSuitAttribute(0);
               break;
            case 5:
               removeMoreItem(_loc3_.data);
               break;
            case 6:
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.hasItemByEntityId(_loc3_.itemVo.entityId);
               if(_loc4_ == null)
               {
                  _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().fashionsBag.hasItemByEntityId(_loc3_.itemVo.entityId);
               }
               if(_loc4_)
               {
                  if(_loc4_.id.toString().substr(0,1) == "2")
                  {
                     UserModelManager.getIns().getCurretPlayerInfo().equipsBag.removeItemByEntityId(_loc3_.itemVo.entityId);
                     UserModelManager.getIns().getCurretPlayerInfo().equipsBag.addItem(_loc3_.itemVo);
                  }
                  if(_loc4_.id.toString().substr(0,1) == "3")
                  {
                     UserModelManager.getIns().getCurretPlayerInfo().fashionsBag.updateItemByObject(_loc3_.itemVo.cloneToObject());
                  }
               }
         }
         if(UserModelManager.getIns().playerUserVo1)
         {
            if(UserModelManager.getIns().playerUserVo1.mode == 3)
            {
               facade.sendNotification("nfSkillMode",{
                  "user":UserModelManager.getIns().playerUserVo1,
                  "check":1
               });
               facade.sendNotification("nfItemMode",{
                  "user":UserModelManager.getIns().playerUserVo1,
                  "check":1
               });
            }
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            if(UserModelManager.getIns().playerUserVo2.mode == 3)
            {
               facade.sendNotification("nfSkillMode",{
                  "user":UserModelManager.getIns().playerUserVo2,
                  "check":1
               });
               facade.sendNotification("nfItemMode",{
                  "user":UserModelManager.getIns().playerUserVo2,
                  "check":1
               });
            }
         }
         _loc3_.destory();
         _loc3_ = null;
      }
      
      private function changePlayerInfo(param1:int, param2:int) : void
      {
         var _loc3_:UserVO = null;
         if(param1 == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p1;
         }
         else if(param1 == 2)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().p2;
         }
         facade.sendNotification("nfPlayerInfoChange",_loc3_);
         if(param2.toString().substr(0,1) == "4")
         {
            facade.sendNotification("NF_PLAYER_CHANGE_MAGIC_WEAPON",param1);
         }
         else
         {
            facade.sendNotification("nfPlayerChangeFashion",param1);
         }
         facade.sendNotification("NF_ROLE_FIGHT_UPDATE");
      }
      
      private function removeMoreItem(param1:Object) : void
      {
         var _loc2_:BagVO = null;
         var _loc6_:Object = null;
         var _loc8_:int = 0;
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         if(param1.bagType == 0)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().equipsBag;
         }
         else if(param1.bagType == 1)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag;
         }
         else if(param1.bagType == 2)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().fashionsBag;
         }
         var _loc3_:Array = param1.quality;
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            for each(var _loc7_:ItemVo in _loc2_.itemVos)
            {
               if(String(ItemVoManager.getIns().getPropQuality(_loc7_.id)) == String(_loc3_[_loc8_]).substr(0,1))
               {
                  if(String(_loc7_.id).substr(0,1) != "4" && CommonConfig.noBatchSell.indexOf(String(_loc7_.id)) == -1)
                  {
                     _loc4_.push({
                        "itemId":_loc7_.id,
                        "entityId":_loc7_.entityId,
                        "num":_loc7_.count,
                        "bagType":param1.bagType
                     });
                  }
               }
            }
            _loc8_++;
         }
         for each(_loc6_ in _loc4_)
         {
            UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc6_.itemId,-1);
         }
      }
   }
}

