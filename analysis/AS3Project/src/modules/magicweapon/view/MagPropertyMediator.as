package modules.magicweapon.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.VipModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.magicweapon.model.MagicModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MagPropertyMediator extends Mediator
   {
      
      private var _viewer:MagPropertyView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function MagPropertyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MagPropertyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_qx").addEventListener("click",onClick);
         _viewer.getBtn("btn_qd").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(param["resetType"] == 1)
         {
            param["resetType"] = 0;
         }
         switch(_loc2_.name)
         {
            case "btn_close":
            case "btn_qx":
               param["new"] = 2;
               break;
            case "btn_qd":
               param["new"] = 1;
         }
         requestData(param);
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PROPERTY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PROPERTY" === _loc2_)
         {
            param = param1.getBody();
            param["new"] = 0;
            requestData(param);
            container.addChild(_viewer);
            _viewer.visible = false;
         }
      }
      
      private function requestData(param1:Object) : void
      {
         var _loc2_:RequestVO = null;
         if(SecondPassWordCmd.doSecond("scene.equipHandler.resetAmulet",param1,resetBackFun))
         {
            _loc2_ = new RequestVO("scene.equipHandler.resetAmulet",param1,resetBackFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function updateNum(param1:Object) : void
      {
         if(param1.amuletLuckyReset)
         {
            MagicModelManager.getIns().updateLucky(param1.amuletLuckyReset);
         }
         if(param1.vipMagicEquipNum)
         {
            VipModelManager.getIns().vipInfoVo.magicEquipNum = param1.vipMagicEquipNum;
         }
      }
      
      private function resetBackFun(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace(param1);
         updateNum(param1);
         var _loc3_:Object = param1["magicEquip"];
         if(_viewer.parent)
         {
            _viewer.visible = true;
            _viewer.update(_loc3_);
            if(param1.itemId > 0 && param1.itemNum > 0)
            {
               _loc2_ = new UpdateVo();
               _loc2_.itemId = param1.itemId;
               _loc2_.num = param1.itemNum;
               _loc2_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            }
         }
         else if(_loc3_ != null)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemVo = new ItemVo();
            _loc2_.itemVo.buildFromObject(_loc3_);
            _loc2_.type = param1["pNum"];
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc2_);
            facade.sendNotification("UPDATE");
            CreateComponent.createAutoWarnBar("法宝属性替换成功");
         }
         else
         {
            facade.sendNotification("UPDATE");
            CreateComponent.createAutoWarnBar("法宝保留旧属性");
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

