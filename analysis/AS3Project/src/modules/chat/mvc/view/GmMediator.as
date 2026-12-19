package modules.chat.mvc.view
{
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class GmMediator extends Mediator
   {
      
      public function GmMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["INPUT_GM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("INPUT_GM" === _loc2_)
         {
            addTestItem(String(param1.getBody()));
         }
      }
      
      private function addAttr(param1:String, param2:Number = 100000) : void
      {
         var _loc3_:RequestVO = new RequestVO("scene.gmHandler.addAttribute",{
            "attr":param1,
            "num":param2,
            "pNum":1
         },isAddSucceed);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function addTestItem(param1:String) : void
      {
         var arr:Array;
         var vo:RequestVO;
         var obj:Object;
         var arr2:Array;
         var i:Number;
         var s:Array;
         var arrJson:Array;
         var str:String;
         var itemId:Number;
         var itemNum:Number;
         var length:Number;
         var itemType:String;
         var content:String = param1;
      }
      
      private function openModule(param1:String) : void
      {
         var _loc2_:Object = {};
         _loc2_["wareHouse"] = "CMD_CREATE_WAREHOUSE";
         _loc2_["gameHelp"] = "CMD_CREATE_GAMEHELP";
         facade.sendNotification(_loc2_[param1]);
      }
      
      private function isAddSucceed(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         trace("增加成功",param1);
         if(param1.level)
         {
            return;
         }
         if(param1["item"])
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemVo = new ItemVo();
            _loc2_.itemVo.buildFromObject(param1.item);
            _loc2_.itemVo.count = param1.count;
            _loc2_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         else if(param1["attr"])
         {
            if(param1.hasOwnProperty("pNum"))
            {
               param1["attr"].type = param1.pNum;
            }
            updatePlayerInfo(param1["attr"]);
         }
         else
         {
            facade.sendNotification("CMD_ADD_REMOVE_ITEM",{"addItem":[{
               "count":param1.count,
               "id":param1.item.id,
               "itemType":param1.item.itemType
            }]});
         }
      }
      
      private function updatePlayerInfo(param1:Object) : void
      {
         var _loc3_:UpdateVo = null;
         for(var _loc2_:String in param1)
         {
            _loc3_ = new UpdateVo();
            _loc3_.type = param1.type;
            _loc3_.key = _loc2_;
            _loc3_.num = Number(param1[_loc2_]);
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc3_);
         }
      }
   }
}

