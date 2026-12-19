package modules.refine.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class DismantleMediator extends Mediator
   {
      
      private var _viewer:DismantleView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function DismantleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new DismantleView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_DISMANTLE",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestProxy = null;
         trace(param1.data);
         if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",param1.data);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP");
         }
         else if(param1.type == "CLICK_DISMANTLE")
         {
            param = param1.data;
            _loc2_ = new RequestProxy();
            _loc2_.sendMessageSPW("scene.equipHandler.dismantleEquip",backFunction,param);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var itemVos:Vector.<ItemVo>;
         var i:int;
         var o:Object;
         var itemVo:ItemVo;
         var url:String;
         var vo:UpdateVo;
         var snum:int;
         var data:Object = param1;
         trace(data);
         updateGem(data.gem);
         itemVos = new Vector.<ItemVo>();
         i = 0;
         while(i < data.addItem.length)
         {
            o = data.addItem[i];
            itemVo = new ItemVo();
            if(o.num > 0)
            {
               itemVo.id = o.id;
               itemVo.count = o.num;
               itemVos.push(itemVo);
            }
            i = i + 1;
         }
         if(data.equip)
         {
            itemVo = new ItemVo();
            itemVo.buildFromObject(data.equip);
            itemVos.push(itemVo);
         }
         url = ResourceManager.getIns().getAssetURLByName("sound");
         vo = new UpdateVo();
         vo.entityId = data.entityId;
         vo.type = 2;
         facade.sendNotification("CMD_UPDATE_BACKPACK",vo);
         MusicManager.getIns().playSoundEffect(url,"strengthenCompound");
         snum = itemVos.length + 7;
         snum = snum < 9 ? 9 : snum;
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + snum,
            "effect":_viewer.getMovieClip("effect_mc")
         });
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               _viewer.clearPropBody(true);
            };
         })(),1000);
         i = 0;
         while(i < itemVos.length)
         {
            vo = new UpdateVo();
            vo.itemVo = itemVos[i];
            vo.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",vo);
            i = i + 1;
         }
         if(_viewer.isUseProp)
         {
            vo = new UpdateVo();
            vo.setItemId(CommonConfig.dismantleItemId,1,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",vo);
         }
         facade.sendNotification(RefineConst.REFRESH_BAG);
      }
      
      private function updateGem(param1:int) : void
      {
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DISMANTLE","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_DISMANTLE":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  trace("现在是拆解");
                  _viewer.addPropBody(param1.getBody() as ItemVo);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

