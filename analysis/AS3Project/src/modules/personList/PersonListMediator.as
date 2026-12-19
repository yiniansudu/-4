package modules.personList
{
   import flash.events.MouseEvent;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import modules.MediatorBasic;
   import modules.personList.model.PLRequestProxy;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonListMediator extends MediatorBasic
   {
      
      private var _viewer:PersonListModule;
      
      private var proxy:PLRequestProxy;
      
      public function PersonListMediator(param1:Object = null)
      {
         NAME = "PersonListMediator";
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as PersonListModule;
         super.onRegister();
         _viewer.backFunction = backFunction;
         _viewer.btnReturn.addEventListener("click",onClick);
         _viewer.btnSearch.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         switch(param1.currentTarget)
         {
            case _viewer.btnSearch:
               _loc2_ = proxy.search(_viewer.name);
               if(_loc2_.length == 0)
               {
                  CreateComponent.createAutoWarnBar("没有找到");
               }
               else
               {
                  _viewer.setData(_loc2_);
               }
               break;
            case _viewer.btnReturn:
               _viewer.setData(BattleModelManager.getIns().userList2);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         switch(param1.type)
         {
            case 9:
               proxy.setPK(param1.vo);
               break;
            case 10:
               proxy.setChatParivate(param1.vo);
               break;
            case 11:
               proxy.setCheckPerson(param1.vo);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:LevelConfigVO = null;
         var _loc3_:String = param1.getName();
         if("UPDATE_PLAYER_LIST" === _loc3_)
         {
            _loc2_ = BattleModelManager.getIns().levelInfo;
            if(_loc2_ && _loc2_.id == 1004)
            {
               _viewer.setData(BattleModelManager.getIns().userList2);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_PLAYER_LIST"];
      }
      
      override protected function pauseGame() : void
      {
         proxy = new PLRequestProxy("PLRequestProxy");
         facade.registerProxy(proxy);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PLRequestProxy");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

