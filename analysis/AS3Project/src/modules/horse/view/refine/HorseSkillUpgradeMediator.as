package modules.horse.view.refine
{
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import modules.EventMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HorseSkillUpgradeMediator extends EventMediator
   {
      
      protected var viewer:HorseSkillUpgradeView = new HorseSkillUpgradeView();
      
      protected var proxy:RequestProxy;
      
      protected var param:Object;
      
      protected var isMoreUp:Boolean;
      
      protected var clearId:Number;
      
      public function HorseSkillUpgradeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new RequestProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         isMoreUp = false;
         param = viewer.param;
         if(param1 == "btn_close")
         {
            clearTimeout(clearId);
            viewer.removeFromParent();
         }
         else if(param1 == "btn_upgrade")
         {
            Unify.checkAndFastBuy(viewer.pData.itemId,viewer.pData.itemNum,sendMessage);
         }
         else if(param1 == "btn_upgrade_more")
         {
            isMoreUp = true;
            viewer.show("btn_cancel");
            sendMessage();
         }
         else if(param1 == "btn_cancel")
         {
            this.cancelUpgrade();
         }
      }
      
      protected function sendMessage() : void
      {
         if(viewer.hasItem)
         {
            proxy.sendMessage("scene.animalHandler.upgradeHorseSkill",callBack,param);
         }
         else
         {
            this.cancelUpgrade();
         }
      }
      
      protected function cancelUpgrade() : void
      {
         isMoreUp = false;
         viewer.hide("btn_cancel");
         clearTimeout(clearId);
      }
      
      protected function callBack(param1:Object) : void
      {
         param1["removeItems"] = [{
            "id":param1.itemId,
            "num":param1.num
         }];
         proxy.alert(0,"升级成功");
         proxy.updateSaveData(param1);
         viewer.skillUpgrade();
         facade.sendNotification(Const.NF_HORSE_SKILL_UPGRADE,param1);
         if(isMoreUp)
         {
            if(viewer.parent)
            {
               clearId = setTimeout(sendMessage,1000);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SKILL_UPGRADE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SKILL_UPGRADE" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

