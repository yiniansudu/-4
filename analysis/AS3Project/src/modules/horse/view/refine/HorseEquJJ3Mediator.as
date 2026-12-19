package modules.horse.view.refine
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.horse.model.HorseModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HorseEquJJ3Mediator extends HorseEquQHMediator
   {
      
      public function HorseEquJJ3Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorseEquJJ3View();
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var send:* = function(param1:Boolean):void
         {
            proxy.sendMessageSPWByType("scene.equipHandler.petEquipmentEvolve",callBack,data,param1);
         };
         var data:Object = e.data;
         var proxy:RequestProxy = new RequestProxy();
         if(data.type == 1)
         {
            proxy.againSure(0,HorseEquJJ3View(_viewer).againTip).backFunction = function():void
            {
               send(true);
            };
         }
         else
         {
            send(false);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PET_EQU_JJ_3_OPEN","PET_EQU_CLOSE"];
      }
      
      protected function callBack(param1:Object) : void
      {
         var props:Array;
         var url:String;
         var data:Object = param1;
         trace(data);
         if(data.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = data.gem;
         }
         props = _viewer.getPropNums();
         url = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(url,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s8",
            "effect":_viewer.getMovieClip("effect_mc")
         });
         HorseEquJJ3View(_viewer).clearPropBodyNoNew();
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               var _loc1_:Object = data.addItems[0].item;
               HorseModelManager.getIns().addHorseEquip(_loc1_);
               updateBackpack(data.removeItems);
               updateEquipment(_loc1_);
               updatePet(_loc1_);
            };
         })(),1000);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("PET_EQU_JJ_3_OPEN" === _loc2_)
         {
            initViewer(param1.getBody() as ItemVo);
         }
      }
      
      override protected function updateBackpack(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:UpdateVo = null;
         var _loc3_:ItemVo = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            _loc2_ = new UpdateVo();
            if(_loc4_.hasOwnProperty("id"))
            {
               _loc2_.itemId = _loc4_.id;
               _loc2_.num = _loc4_.num;
               _loc2_.type = 2;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
            }
            else
            {
               _loc3_ = new ItemVo();
               _loc3_.entityId = _loc4_.entityId;
               HorseModelManager.getIns().removeHorseEquip(_loc3_);
            }
            _loc5_++;
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("event-click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

