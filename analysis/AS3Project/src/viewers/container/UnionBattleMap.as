package viewers.container
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.GameData;
   import modules.ApplicationFacade;
   import modules.union.model.UnionModelManager;
   import modules.unionRedpacket.view.UnRedRainMediator;
   import viewers.entitys.man.RoleEntity;
   
   public class UnionBattleMap extends BattleMap
   {
      
      private var container:MovieClip;
      
      private var photo:MovieClip;
      
      private var record:MovieClip;
      
      private var facade:ApplicationFacade;
      
      public function UnionBattleMap()
      {
         super();
         facade = ApplicationFacade.getInstance();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:Class = null;
         var _loc4_:int = 0;
         var _loc3_:SimpleButton = null;
         super.onMapComplete(param1);
         if(UnionModelManager.getIns().unionData.level >= 2)
         {
            _loc2_ = _ass.getClass("toolTop","unionToolTop");
            container = new _loc2_();
            container.x = (GameData.stage.stageWidth - container.width) / 2 + 100;
            container.y = 10;
            _tipsprite.addChild(container);
            photo = container.photo;
            closePhoto();
            _loc4_ = 0;
            while(_loc4_ < container.numChildren)
            {
               _loc3_ = container.getChildAt(_loc4_) as SimpleButton;
               if(_loc3_)
               {
                  _loc3_.addEventListener("click",onClick);
                  if(_loc3_.name == "btn_redSend" || _loc3_.name == "btn_RedRecord")
                  {
                     _loc3_.visible = false;
                  }
               }
               _loc4_++;
            }
            _loc4_ = 0;
            while(_loc4_ < photo.numChildren)
            {
               _loc3_ = photo.getChildAt(_loc4_) as SimpleButton;
               if(_loc3_)
               {
                  _loc3_.addEventListener("click",onClick);
               }
               _loc4_++;
            }
            if(container.hasOwnProperty("record"))
            {
               record = container.record;
               closeRecord();
               _loc4_ = 0;
               while(_loc4_ < record.numChildren)
               {
                  _loc3_ = record.getChildAt(_loc4_) as SimpleButton;
                  if(_loc3_)
                  {
                     _loc3_.addEventListener("click",onClick);
                  }
                  _loc4_++;
               }
               addUnionRed();
            }
         }
      }
      
      private function addUnionRed() : void
      {
         facade.registerMediator(new UnRedRainMediator("UN_RED_RAIN_MEDIATOR",container));
      }
      
      private function removeUnionRed() : void
      {
         facade.removeMediator("UN_RED_RAIN_MEDIATOR");
      }
      
      protected function openPhoto() : void
      {
         photo.visible = true;
         photo.stage.addEventListener("mouseMove",onMove);
      }
      
      protected function closePhoto() : void
      {
         photo.visible = false;
         photo.stage.removeEventListener("mouseMove",onMove);
      }
      
      protected function openRecord() : void
      {
         record.visible = true;
         record.stage.addEventListener("mouseMove",onMove);
      }
      
      protected function closeRecord() : void
      {
         record.visible = false;
         record.stage.removeEventListener("mouseMove",onMove);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_shop":
               facade.sendNotification("CMD_CREATE_UNION_DECORATE");
               break;
            case "btn_lib":
               facade.sendNotification("CMD_CREATE_UNION_DECORATE","lib");
               break;
            case "btn_camera":
               openPhoto();
               break;
            case "btn_one":
               closePhoto();
               facade.sendNotification("CMD_SAVE_BITMAP","role");
               break;
            case "btn_all":
               closePhoto();
               facade.sendNotification("CMD_SAVE_BITMAP");
               break;
            case "btn_back":
               facade.sendNotification("cmdCreateBattle",1004);
               break;
            case "btn_redSend":
               facade.sendNotification("CMD_CREATE_UN_REDPACKET",1);
               break;
            case "btn_RedRecord":
               openRecord();
               break;
            case "btn_redMy":
               closeRecord();
               facade.sendNotification("CMD_CREATE_UN_REDPACKET",2);
               break;
            case "btn_redTotal":
               closeRecord();
               facade.sendNotification("CMD_CREATE_UN_REDPACKET",3);
         }
      }
      
      private function onMove(param1:MouseEvent) : void
      {
         if(photo.mouseX > photo.width || photo.mouseX < 0 || photo.mouseY > photo.height)
         {
            closePhoto();
         }
         if(record)
         {
            if(record.mouseX > record.width || record.mouseX < 0 || record.mouseY > record.height)
            {
               closeRecord();
            }
         }
      }
      
      override protected function onAddedPlayerAfter(param1:RoleEntity) : void
      {
         super.onAddedPlayerAfter(param1);
         param1.enableClick(true);
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         if(container)
         {
            _loc2_ = 0;
            while(_loc2_ < container.numChildren)
            {
               _loc1_ = container.getChildAt(_loc2_) as SimpleButton;
               if(_loc1_)
               {
                  _loc1_.removeEventListener("click",onClick);
               }
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < photo.numChildren)
            {
               _loc1_ = container.getChildAt(_loc2_) as SimpleButton;
               if(_loc1_)
               {
                  _loc1_.removeEventListener("click",onClick);
               }
               _loc2_++;
            }
            closePhoto();
            if(container.hasOwnProperty("record"))
            {
               closeRecord();
               _loc2_ = 0;
               while(_loc2_ < record.numChildren)
               {
                  _loc1_ = record.getChildAt(_loc2_) as SimpleButton;
                  if(_loc1_)
                  {
                     _loc1_.removeEventListener("click",onClick);
                  }
                  _loc2_++;
               }
               removeUnionRed();
            }
            if(container.parent && container.parent.contains(container))
            {
               container.parent.removeChild(container);
            }
            container = null;
         }
         super.destroy();
      }
   }
}

