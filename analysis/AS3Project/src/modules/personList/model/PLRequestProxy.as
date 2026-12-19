package modules.personList.model
{
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import models.vo.module.FriendVo;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import modules.teacherStudent.model.TSRequestProxy;
   
   public class PLRequestProxy extends TSRequestProxy
   {
      
      public static const NAME:String = "PLRequestProxy";
      
      public function PLRequestProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function setChatParivate(param1:FriendVo) : void
      {
         var _loc2_:ChatPrivateProxy = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
         _loc2_.push(param1);
         facade.sendNotification("CMD_CREATE_CHAT_PRIVATE");
      }
      
      override public function setPK(param1:FriendVo) : void
      {
         facade.sendNotification("cmdMutilplayerInvite",{"targetId":param1.uid});
      }
      
      public function search(param1:String) : Object
      {
         var _loc6_:int = 0;
         var _loc5_:UserVO = null;
         var _loc2_:RegExp = null;
         var _loc3_:Array = null;
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < BattleModelManager.getIns().userList2.length)
         {
            _loc5_ = BattleModelManager.getIns().userList2[_loc6_];
            _loc2_ = new RegExp(param1,"g");
            _loc3_ = _loc5_.name.match(_loc2_);
            if(_loc3_.length > 0)
            {
               _loc4_.push(_loc5_);
            }
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

