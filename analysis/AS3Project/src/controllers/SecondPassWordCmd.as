package controllers
{
   import com.game.net.AssetManager;
   import flash.net.FileReference;
   import models.GameData;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SecondPassWordCmd extends UICommnd
   {
      
      public static const SET:String = "set";
      
      public static const CANCEL:String = "cancel";
      
      public static const INPUT:String = "input";
      
      public static const RESET:String = "reset";
      
      private var isLoad:Boolean = false;
      
      private var type:String;
      
      private var data:Object;
      
      private var view:PassWordView;
      
      private var password:String;
      
      public function SecondPassWordCmd()
      {
         super();
      }
      
      public static function doSecond(param1:String, param2:Object, param3:Function, param4:Function = null, param5:Function = null) : Boolean
      {
         param2.doBackFun = param3;
         param2.doType = param1;
         param2.doInputComCb = param4;
         param2.errBackFunc = param5;
         trace("UserModelManager.getIns().getRootPlayInfo().isPassword==",UserModelManager.getIns().getRootPlayInfo().isPassword);
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
         {
            Unify.sendNotification("CMD_SECOND_PASSWORD",param2,"input");
            return false;
         }
         return true;
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SECOND_PASSWORD";
         type = param1.getType();
         data = param1.getBody();
         if(isLoad == false)
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("secondPassword"),"swf",onLoadC,onProgree);
         }
         else
         {
            selectView();
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         isLoad = true;
         this.removeChild(load);
         load = null;
         selectView();
      }
      
      private function selectView() : void
      {
         if(view == null)
         {
            view = new PassWordView();
         }
         this.addChild(view);
         view.openView(type);
         view.newAddEventListener("create",onSendMessage);
         view.newAddEventListener("change",onSendMessage);
         view.newAddEventListener("remove",onSendMessage);
         view.newAddEventListener("apply",onSendMessage);
         view.newAddEventListener("reset",onSendMessage);
         view.newAddEventListener("input",onSendMessage);
      }
      
      private function savePassword() : void
      {
         var _loc1_:FileReference = new FileReference();
         _loc1_.save("你的造梦西游4二级密码是:" + password,"造梦4二级密码.txt");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:Object = {};
         var _loc4_:String = "connector.entryHandler.setSecondPassword";
         var _loc2_:Function = backSetPassword;
         switch(param1.type)
         {
            case "create":
               _loc3_.password = param1.data;
               _loc3_.type = 1;
               this.password = _loc3_.password;
               break;
            case "change":
               _loc3_.password = param1.data;
               _loc3_.oldPassword = view.txt1_text;
               _loc3_.type = 2;
               this.password = _loc3_.password;
               break;
            case "remove":
               _loc3_.oldPassword = param1.data;
               _loc3_.type = 3;
               break;
            case "apply":
            case "reset":
               _loc4_ = "connector.entryHandler.resetSecondPassword";
               _loc3_.type = param1.data;
               _loc2_ = backReset;
               break;
            case "input":
               if(GameData.playerIsInGameMenu)
               {
                  _loc3_.oldPassword = param1.data;
                  _loc3_.type = 4;
               }
               else
               {
                  _loc3_.oldPassword = param1.data;
                  _loc4_ = "scene.playerSecondHandler.checkSecondPassword";
                  _loc2_ = backIsSucceed;
               }
         }
         var _loc5_:RequestVO = new RequestVO(_loc4_,_loc3_,_loc2_);
         _loc5_.allwayCallBack = allwayCallBack;
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function allwayCallBack(param1:Object = null) : void
      {
         if(param1 && param1.code != 200 && data && data.errBackFunc != null)
         {
            data.errBackFunc(param1);
         }
      }
      
      private function createWarn(param1:String) : void
      {
         var str:String = param1;
         var warnBar:WarnBar = CreateComponent.createWarnBar(str);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onSure:Function;
            return onSure = function(param1:MoonEvent):void
            {
               savePassword();
            };
         })());
      }
      
      private function backSetPassword(param1:Object) : void
      {
         if(param1.type == 1)
         {
            UserModelManager.getIns().getRootPlayInfo().isPassword = 2;
            createWarn("二级密码设置成功,是否需要把二级密码保存在本机上");
         }
         else if(param1.type == 2)
         {
            createWarn("二级密码修改成功,是否需要把二级密码保存在本机上");
         }
         else if(param1.type == 3)
         {
            CreateComponent.createAutoWarnBar("二级密码删除成功");
            UserModelManager.getIns().getRootPlayInfo().isPassword = 1;
         }
         else if(param1.type == 4)
         {
            inputComplete();
         }
         view.removeFromParent();
      }
      
      private function backIsSucceed(param1:Object) : void
      {
         view.removeFromParent();
         inputComplete();
      }
      
      private function backReset(param1:Object) : void
      {
         view.removeFromParent();
         var _loc2_:Number = Number(param1.passwordExpiredTime);
         UserModelManager.getIns().getRootPlayInfo().passwordExpiredTime = _loc2_;
         if(_loc2_ > 0)
         {
            CreateComponent.createAutoWarnBar("重置二级密码成功",3,176);
         }
         else
         {
            CreateComponent.createAutoWarnBar("取消二级密码重置",3,177);
         }
      }
      
      private function inputComplete() : void
      {
         var _loc1_:RequestVO = null;
         if(type == "input")
         {
            UserModelManager.getIns().getRootPlayInfo().isPassword = 3;
         }
         facade.sendNotification("NF_SECOND_PASSWORD_COMPLETE",data);
         if(data && data.hasOwnProperty("doBackFun"))
         {
            _loc1_ = new RequestVO(data.doType,data,data.doBackFun);
            _loc1_.allwayCallBack = allwayCallBack;
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         if(data && data.hasOwnProperty("doInputComCb"))
         {
            data.doInputComCb && data.doInputComCb();
         }
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import org.moon.TipsManager;

class PassWordView extends BasicView
{
   
   public static const CREATE:String = "create";
   
   public static const CHANGE:String = "change";
   
   public static const REMOVE:String = "remove";
   
   public static const APPLY:String = "apply";
   
   private var type:String;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var txt3:TextField;
   
   private var maxChars:int = 6;
   
   public function PassWordView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "secondPassword";
   }
   
   private function removeMainPanel() : void
   {
      var _loc2_:int = 0;
      var _loc1_:SimpleButton = null;
      if(mainPanel && this.contains(mainPanel))
      {
         _loc2_ = 0;
         while(_loc2_ < mainPanel.numChildren)
         {
            _loc1_ = mainPanel.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.removeEventListener("click",onClick);
            }
            _loc2_++;
         }
         while(mainPanel.numChildren > 0)
         {
            mainPanel.removeChildAt(0);
         }
         this.removeChild(mainPanel);
      }
      mainPanel = null;
   }
   
   public function openView(param1:String) : void
   {
      var _loc4_:TextField = null;
      var _loc3_:String = null;
      var _loc5_:TextField = null;
      var _loc7_:int = 0;
      var _loc2_:SimpleButton = null;
      var _loc6_:TextField = null;
      this.type = param1;
      removeMainPanel();
      switch(param1)
      {
         case "set":
            mainPanel = getMovieClip("password_set");
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 1)
            {
               mainPanel["btn_set_change"].visible = false;
               mainPanel["btn_set_remove"].visible = false;
               mainPanel["btn_wjmm"].visible = false;
            }
            else
            {
               mainPanel["btn_set_create"].visible = false;
            }
            _loc4_ = CreateComponent.createTextMultiline(250,200,450,160,"left",20,0,false);
            _loc4_.text = ItemVoManager.getIns().getTipsContentById(77);
            mainPanel.addChild(_loc4_);
            break;
         case "remove":
            mainPanel = getMovieClip("password_remove");
            break;
         case "create":
            mainPanel = getMovieClip("password_create");
            break;
         case "change":
            mainPanel = getMovieClip("password_change");
            break;
         case "apply":
            mainPanel = getMovieClip("password_apply");
            _loc4_ = CreateComponent.createTextMultiline(260,240,404,100,"left",18,0,false);
            _loc4_.text = ItemVoManager.getIns().getTipsContentById(175);
            mainPanel.addChild(_loc4_);
            break;
         case "reset":
            mainPanel = getMovieClip("password_reset");
            _loc4_ = CreateComponent.createTextMultiline(263,229,420,100,"left",18,0,false);
            _loc3_ = ItemVoManager.getIns().getTipsContentById(174);
            _loc4_.htmlText = TipsManager.align(_loc3_);
            mainPanel.addChild(_loc4_);
            _loc5_ = CreateComponent.createTextField(317,320,301,30,"center",18,0,false);
            _loc5_.text = DateModelManager.getIns().getSecondPassTime();
            mainPanel.addChild(_loc5_);
            break;
         case "input":
            mainPanel = getMovieClip("password_input");
            mainPanel["btn_wjmm"].visible = !Unify.playerIsFight;
      }
      this.addChild(mainPanel);
      _loc7_ = 0;
      while(_loc7_ < mainPanel.numChildren)
      {
         _loc2_ = mainPanel.getChildAt(_loc7_) as SimpleButton;
         if(_loc2_)
         {
            _loc2_.addEventListener("click",onClick);
         }
         _loc6_ = mainPanel.getChildAt(_loc7_) as TextField;
         if(_loc6_)
         {
            _loc6_.maxChars = maxChars;
            switch(_loc6_.name.split("_")[2])
            {
               case "1":
                  txt1 = _loc6_;
                  break;
               case "2":
                  txt2 = _loc6_;
                  break;
               case "3":
                  txt3 = _loc6_;
            }
         }
         _loc7_++;
      }
      if(param1 == "input")
      {
         txt1.displayAsPassword = true;
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      switch(param1.currentTarget.name)
      {
         case "btn_close":
            this.removeFromParent();
            break;
         case "btn_set_create":
            openView("create");
            break;
         case "btn_set_change":
            openView("change");
            break;
         case "btn_set_remove":
            openView("remove");
            break;
         case "btn_create_create":
            checkPassword(txt1,txt2,"create");
            break;
         case "btn_change_change":
            if(txt1.text.length == maxChars)
            {
               checkPassword(txt2,txt3,"change");
            }
            else
            {
               CreateComponent.createAutoWarnBar("原始密码少于" + maxChars + "位数");
            }
            break;
         case "btn_remove_remove":
            if(txt1.text.length == maxChars)
            {
               this.newDispatchEvent(type,txt1.text);
            }
            else
            {
               CreateComponent.createAutoWarnBar("原始密码少于" + maxChars + "位数");
            }
            break;
         case "btn_input_sure":
            if(txt1.text.length == maxChars)
            {
               this.newDispatchEvent(type,txt1.text);
            }
            else
            {
               CreateComponent.createAutoWarnBar("原始密码少于" + maxChars + "位数");
            }
            this.addCover(0.5);
            break;
         case "btn_wjmm":
            if(UserModelManager.getIns().getRootPlayInfo().passwordExpiredTime == 0)
            {
               openView("apply");
            }
            else
            {
               openView("reset");
            }
            break;
         case "btn_reset_sure":
            this.removeFromParent();
            break;
         case "btn_reset_cancel":
            this.newDispatchEvent(type,0);
            break;
         case "btn_apply_sure":
            this.newDispatchEvent(type,1);
      }
      switch(param1.currentTarget.name)
      {
         case "btn_close":
         case "btn_apply_sure":
         case "btn_reset_sure":
         case "btn_reset_cancel":
            break;
         default:
            return;
      }
      Unify.sendNotification("CLOSE_SECOND_PASS");
   }
   
   private function checkPassword(param1:TextField, param2:TextField, param3:String) : void
   {
      if(param1.text == param2.text)
      {
         if(param1.text.length == maxChars)
         {
            this.newDispatchEvent(param3,param1.text);
         }
         else
         {
            CreateComponent.createAutoWarnBar("密码不能少于" + maxChars + "位数");
         }
      }
      else
      {
         CreateComponent.createAutoWarnBar("两次密码不一样,请重新输入");
      }
   }
   
   public function get txt1_text() : String
   {
      return txt1.text;
   }
   
   public function get txt2_text() : String
   {
      return txt2.text;
   }
   
   public function get txt3_text() : String
   {
      return txt3.text;
   }
}
