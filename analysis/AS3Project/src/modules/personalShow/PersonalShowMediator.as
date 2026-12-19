package modules.personalShow
{
   import modules.BasicMediator;
   import modules.personalShow.model.PSDataManager;
   import modules.personalShow.model.PSProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonalShowMediator extends BasicMediator
   {
      
      private var devLocal_viewer:PersonalShowModule;
      
      private var proxy:PSProxy;
      
      public function PersonalShowMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as PersonalShowModule;
         devLocal_viewer.newAddEventListener("change",onChange);
         canStartGame = false;
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.setHideList(param1.data);
      }
      
      override public function setInitData(param1:Object) : void
      {
         this.setData(param1.paramData);
      }
      
      private function setData(param1:Object) : void
      {
         PSDataManager.getIns().initData(param1);
         devLocal_viewer.initTabbar();
         devLocal_viewer.setUid(param1.uid);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_CODE_ERROR");
         nameList.push("UPDATE_CRITICIS");
         nameList.push("CLOSE_PERSON_SHOW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_PERSON_SHOW":
               removeMySelf();
               break;
            case "UPDATE_CRITICIS":
               devLocal_viewer.updateCriticis();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PSProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Object = null;
         super.buttonHandler(param1);
         if(param1 == "btn_like")
         {
            TipsManager.getIns().removeTips();
            _loc2_ = devLocal_viewer.uid;
            if(Unify.uidIsMySelf(_loc2_) == false)
            {
               _loc3_ = PSDataManager.getIns().likeUid;
               if(_loc3_.hasOwnProperty(_loc2_) == false)
               {
                  proxy.criticism({
                     "uid":_loc2_,
                     "type":0
                  });
               }
               else
               {
                  proxy.alert(0,"今天已经给他点过赞了");
               }
            }
            else
            {
               proxy.alert(0,"不能给自己点赞");
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PSProxy");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

