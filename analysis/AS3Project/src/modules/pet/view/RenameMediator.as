package modules.pet.view
{
   import com.game.utils.StringUtils;
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.pet.PetItemVo;
   import modules.EventMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RenameMediator extends EventMediator
   {
      
      protected var viewer:RenameView = new RenameView();
      
      protected var itemVo:PetItemVo;
      
      protected var proxy:RequestProxy;
      
      public function RenameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new RequestProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var param:Object;
         var id:int;
         var value:String;
         var btnName:String = param1;
         if(btnName == "btn_suer")
         {
            if(viewer.newName == "")
            {
               proxy.alert(0,"名字不能为空");
               return;
            }
            if(viewer.newName == itemVo.newName)
            {
               proxy.alert(0,"名字相同无需修改");
               return;
            }
            param = viewer.param;
            id = 237 + param.type;
            value = StringUtils.filterChatContent(Unify.tip(id,param.name));
            viewer.againSure(0,value).backFunction = function():void
            {
               param["entityId"] = itemVo.entityId;
               proxy.sendMessage("scene.animalHandler.changeAnimalName",backFun,param);
            };
         }
         viewer.removeFromParent();
      }
      
      protected function backFun(param1:Object) : void
      {
         itemVo.newName = param1.name;
         param1["removeItems"] = [{
            "id":param1.itemId,
            "num":param1.needNum
         }];
         proxy.updateSaveData(param1);
         facade.sendNotification("RENAME_COMPLETE",param1.name);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RENAME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_RENAME" === _loc2_)
         {
            container.addChild(viewer);
            itemVo = param1.getBody() as PetItemVo;
            viewer.update();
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

