package modules.chat.mvc.view
{
   import com.game.utils.StringUtils;
   import flash.display.Sprite;
   import models.constants.Const;
   import modules.chat.mvc.model.ChatModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class OutputMediator extends Mediator
   {
      
      private var _viewer:OutputView;
      
      private var container:Sprite;
      
      private var fronts:Array = new Array("【联盟】","【组队】","【世界】","【系统】");
      
      private var frontsColor:Array = new Array("#00FF00","#00FF00","#00FF00","#FF0000");
      
      public function OutputMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new OutputView();
         container.addChildAt(_viewer,0);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["showbg","hidebg",Const.PUSH_CHAT,"onSendChat","OPEN_INPUTFAST","CLOSE_INPUTFAST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Date = null;
         var _loc2_:String = param1.getName();
         switch(_loc2_)
         {
            case "showbg":
               _viewer.setVisible(true);
               break;
            case "hidebg":
               _viewer.setVisible(false);
               break;
            case Const.PUSH_CHAT:
            case "onSendChat":
               if(ChatModelManager.getIns().isTeamChat)
               {
                  if(_loc2_ == Const.PUSH_CHAT)
                  {
                     return;
                  }
               }
               _loc3_ = param1.getBody();
               _loc4_ = new Date();
               _loc3_.time = _loc4_.toTimeString().split(" ")[0];
               ChatModelManager.getIns().push(_loc3_.scope,_loc3_);
               if(ChatModelManager.getIns().getDataByType(_loc3_.scope).length < 50)
               {
                  showChat(_loc3_);
               }
               else
               {
                  _viewer.text.clear();
                  ChatModelManager.getIns().shift(_loc3_.scope);
                  updateChat(ChatModelManager.getIns().getDataByType(_loc3_.scope));
               }
               break;
            case "OPEN_INPUTFAST":
            case "CLOSE_INPUTFAST":
               _viewer.text.clear();
         }
      }
      
      private function refreshData(param1:String) : String
      {
         return StringUtils.filterChatContent(param1);
      }
      
      private function updateChat(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            showChat(_loc2_);
            _loc3_++;
         }
      }
      
      private function showChat(param1:Object) : void
      {
         var _loc5_:String = "<font color=\'" + frontsColor[param1.kind] + "\'>" + fronts[param1.kind] + "</font>" + "<font color=\'#FFFF00\'>" + param1.from + " " + param1.time + "</font>";
         var _loc4_:XML = new XML(refreshData(param1.content));
         var _loc3_:String = param1.content.split("<text>")[1];
         if(_loc3_)
         {
            _loc3_ = _loc3_.split("</text>")[0];
         }
         else
         {
            _loc3_ = "";
         }
         var _loc2_:String = param1.uid + "\n" + fronts[param1.kind] + "聊天\n" + param1.from + "\n" + _loc3_ + "\n" + param1.time;
         _viewer.text.append(_loc5_,null,false,null,_loc2_);
         _viewer.text.importXML(_loc4_,_loc2_);
      }
      
      private function importXML(param1:XML, param2:String, param3:int) : void
      {
         var _loc8_:int = 0;
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc4_:String = "";
         if(param1.hasOwnProperty("htmlText"))
         {
            _loc4_ += param1.htmlText;
         }
         if(param1.hasOwnProperty("text"))
         {
            _loc4_ += param1.text;
         }
         _loc4_ = param2 + _loc4_;
         var _loc7_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.sprites.sprite.length())
         {
            _loc5_ = param1.sprites.sprite[_loc8_];
            _loc6_ = {};
            _loc6_.src = String(_loc5_.@src);
            _loc6_.index = int(_loc5_.@index) + 2 + param3;
            _loc7_.push(_loc6_);
            _loc8_++;
         }
         _viewer.text.append(_loc4_,_loc7_);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         _viewer.dispose();
         _viewer = null;
      }
   }
}

