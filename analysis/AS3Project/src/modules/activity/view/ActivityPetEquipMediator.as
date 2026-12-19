package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ActivityPetEquipMediator extends Mediator
   {
      
      protected var _viewer:ActivityPetEquipView;
      
      protected var container:Sprite;
      
      public function ActivityPetEquipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new ActivityPetEquipView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_random").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = new Array(2036,2037,2038,2043);
         var _loc3_:int = int(_loc2_[Math.floor(_loc2_.length * Math.random())]);
         facade.sendNotification("cmdCreateBattle",_loc3_,"-1");
         closeMyself();
      }
      
      protected function closeMyself() : void
      {
         facade.sendNotification("CLOSE_MAIN");
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var data:Object;
         var propName:String;
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         var vo:ActivityVo = e.data.vo;
         var index:int = int(e.data.index);
         var copyId:int = int(vo.targetDungeonIds[index]);
         var copyVo:LevelConfigVO = LevelModelManager.getIns().getLevelByID(copyId);
         if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(copyVo.dungeonProp) == null)
         {
            CreateComponent.createAutoWarnBar("道具不足");
            return;
         }
         data = {
            "dungeonProp":copyVo.dungeonProp,
            "battleId":copyId
         };
         propName = ItemVoManager.getIns().getPropName(copyVo.dungeonProp);
         warnBar = CreateComponent.createWarnBar("你确定消耗一个" + propName + "进入该副本吗?");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               facade.sendNotification("enterGateway",data);
               closeMyself();
            };
         })());
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVITY_PETEQUIP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ACTIVITY_PETEQUIP" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("GOTO_COPY",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_random").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

