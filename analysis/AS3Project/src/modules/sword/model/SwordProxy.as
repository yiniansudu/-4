package modules.sword.model
{
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   
   public class SwordProxy extends RequestProxy
   {
      
      public static const NAME:String = "SwordProxy";
      
      private var type:String;
      
      private var pNum:int = 1;
      
      private var id:int;
      
      public function SwordProxy(param1:String = null, param2:Object = null)
      {
         super("SwordProxy",null);
      }
      
      public function request(param1:Object) : void
      {
         type = param1.type;
         pNum = param1.pNum;
         id = param1.swordId;
         sendMessage(type,backRequest,{
            "swordId":id,
            "pNum":pNum
         });
      }
      
      private function backRequest(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:UpdateVo = null;
         if(param1.hasOwnProperty("removeItems"))
         {
            _loc4_ = 0;
            while(_loc4_ < param1.removeItems.length)
            {
               _loc2_ = param1.removeItems[_loc4_];
               _loc3_ = new UpdateVo();
               _loc3_.setItemId(_loc2_.id,_loc2_.num,2);
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
               _loc4_++;
            }
         }
         if(param1.hasOwnProperty("addExp"))
         {
            CreateComponent.createAutoWarnBar("修炼进度+" + param1.addExp);
         }
         this.checkAttr(param1.sword,id);
         this.checkAttr(param1.sword,CommonConfig.LastSword);
         SwordModelManager.getIns().updateBody(param1.sword,pNum);
         facade.sendNotification("SWORD_UPDATE");
      }
      
      private function checkAttr(param1:Object, param2:int) : void
      {
         var _loc3_:Object = null;
         var _loc5_:Object = null;
         var _loc4_:UserVO = null;
         if(param1.hasOwnProperty(param2))
         {
            _loc3_ = param1[param2];
            _loc5_ = SwordModelManager.getIns().curr[param2];
            if(_loc5_ && _loc3_.level > _loc5_.level || _loc5_ == null && _loc3_.level == 1)
            {
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
               _loc4_.updateSword(param2,_loc3_.level);
               if(_loc4_.children)
               {
                  _loc4_.children.updateSword(param2,_loc3_.level);
               }
            }
         }
      }
   }
}

