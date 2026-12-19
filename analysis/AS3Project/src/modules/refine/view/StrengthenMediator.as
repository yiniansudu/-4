package modules.refine.view
{
   import flash.display.Sprite;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.model.RefineModelManager;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class StrengthenMediator extends Mediator
   {
      
      private var _viewer:StrengthenView;
      
      private var container:Sprite;
      
      private var stoneId:int;
      
      private var hasLucky:Boolean;
      
      private var equipLevel:int;
      
      public function StrengthenMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new StrengthenView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_STRENGTHEN",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         trace(param1.data);
         if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",param1.data);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP",param1.data);
         }
         else if(param1.type == "CLICK_STRENGTHEN")
         {
            stoneId = param1.data.stoneId;
            _loc2_ = new RequestVO("scene.equipHandler.intensify",param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
            hasLucky = param1.data["luckyId"] != null;
            _viewer.newRemoveEventListener("CLICK_STRENGTHEN",onSendMessage);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         _viewer.newAddEventListener("CLICK_STRENGTHEN",onSendMessage);
         updateSpirit(param1.totalSpirit);
         _viewer.isLuckySucceed = false;
         if(param1.isSuccess == 1)
         {
            _viewer.addMoreExp();
            _viewer.isLuckySucceed = true;
         }
         var _loc5_:ItemVo = new ItemVo();
         _loc5_.buildFromObject(param1.equip);
         if(param1.hasOwnProperty("part"))
         {
            _loc5_.data = {
               "part":param1.part,
               "pNum":param1.pNum
            };
         }
         _viewer.update(_loc5_);
         var _loc4_:String = ResourceManager.getIns().getAssetURLByName("sound");
         if(equipLevel != _loc5_.level)
         {
            MusicManager.getIns().playSoundEffect(_loc4_,"strengthenCompound");
            equipLevel = _loc5_.level;
            if(hasLucky)
            {
               facade.sendNotification("OPEN_EFFECT",{
                  "label":"s4",
                  "effect":_viewer.getMovieClip("effect_mc")
               });
            }
            else
            {
               facade.sendNotification("OPEN_EFFECT",{
                  "label":"s5",
                  "effect":_viewer.getMovieClip("effect_mc")
               });
            }
         }
         else
         {
            MusicManager.getIns().playSoundEffect(_loc4_,"strengthen");
            if(hasLucky)
            {
               facade.sendNotification("OPEN_EFFECT",{
                  "label":"s2",
                  "effect":_viewer.getMovieClip("effect_mc")
               });
            }
            else
            {
               facade.sendNotification("OPEN_EFFECT",{
                  "label":"s3",
                  "effect":_viewer.getMovieClip("effect_mc")
               });
            }
         }
         var _loc3_:ItemVo = RefineModelManager.getIns().bagHasItemById(stoneId);
         if(_loc3_)
         {
            _viewer.addPropBody(_loc3_);
            facade.sendNotification(RefineConst.REFRESH_BAG);
         }
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(param1.equip);
         _loc2_.type = 6;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_STRENGTHEN","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         switch(param1.getName())
         {
            case "OPEN_STRENGTHEN":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  trace("现在是强化");
                  _loc2_ = param1.getBody() as ItemVo;
                  _viewer.addPropBody(_loc2_);
                  if(String(_loc2_.id).substr(0,1) != "1")
                  {
                     equipLevel = _loc2_.level;
                  }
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

