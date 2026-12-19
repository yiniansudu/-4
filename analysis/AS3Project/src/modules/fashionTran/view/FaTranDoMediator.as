package modules.fashionTran.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.wardRobe.model.WardRobeManager;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FaTranDoMediator extends Mediator
   {
      
      private var _viewer:FaTranDoView;
      
      private var container:Sprite;
      
      public function FaTranDoMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new FaTranDoView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_cztj").addEventListener("click",onClick);
         _viewer.getBtn("btn_cx").addEventListener("click",onClick);
         _viewer.getBtn("btn_cx").addEventListener("mouseOver",onMOver);
         _viewer.getBtn("btn_cz").addEventListener("click",onClick);
      }
      
      private function onSendMessage() : void
      {
         var rvo:RequestVO;
         var proxy:RequestProxy;
         var send:*;
         if(_viewer.hasFashion && _viewer.hasItem)
         {
            rvo = new RequestVO("scene.fashionHandler.fashionTransform",{"entityId":_viewer.entityId},backFunction);
            facade.sendNotification("cmdRequestServer",rvo);
         }
         else if(_viewer.hasFashion == false)
         {
            CreateComponent.createAutoWarnBar("请放入原时装");
         }
         else
         {
            proxy = new RequestProxy();
            if(_viewer.buyIdNum)
            {
               if(ItemVoManager.getIns().getConfigVoById(_viewer.buyIdNum.id,"FastBuy.xml"))
               {
                  send = function():void
                  {
                     _viewer.createBodyPropMessage();
                  };
                  proxy.fastBuyItem({
                     "itemId":_viewer.buyIdNum.id,
                     "backFun":send,
                     "totalNum":_viewer.buyIdNum.num
                  });
               }
               else
               {
                  CreateComponent.createAutoWarnBar("道具不足");
               }
            }
            else
            {
               CreateComponent.createAutoWarnBar("道具不足");
            }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         WardRobeManager.getIns().initData(param1);
         _viewer.updateAll();
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s1",
            "effect":_viewer.getMovieClip("effect_mc")
         });
      }
      
      private function onMOver(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         TipsManager.getIns().showSimple(TipsManager.white("重新选择目标时装"),_loc2_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_cztj":
               facade.sendNotification("OPEN_FA_TRAN_LIST");
               break;
            case "btn_cx":
               TipsManager.getIns().removeTips();
               _viewer.removeFromParent();
               break;
            case "btn_cz":
               onSendMessage();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FA_TRAN_DO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_FA_TRAN_DO" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.updateAll();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_cztj").removeEventListener("click",onClick);
         _viewer.getBtn("btn_cx").removeEventListener("click",onClick);
         _viewer.getBtn("btn_cz").removeEventListener("click",onClick);
         _viewer.getBtn("btn_cx").removeEventListener("mouseOver",onMOver);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

