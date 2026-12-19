package modules.createRole
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.vo.module.CreateRoleVo;
   import modules.ModuleBasic;
   import modules.utils.Unify;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class CreateRoleModule extends ModuleBasic
   {
      
      public static var roleId:int = 0;
      
      private var type:int;
      
      private var saveNum:int;
      
      private var buttons:Vector.<McButton> = new Vector.<McButton>();
      
      private var p1:Bitmap;
      
      private var p2:Bitmap;
      
      private var cartoon:MovieClip;
      
      private var index:int = 0;
      
      public function CreateRoleModule(param1:Object)
      {
         super();
         this.type = param1.type;
         this.saveNum = param1.saveNum;
      }
      
      public static function get isYT() : Boolean
      {
         if(CreateRoleModule.roleId == 0)
         {
            return Unify.currPlayer.p1.charID == 20001;
         }
         return CreateRoleModule.roleId == 20001;
      }
      
      public static function get isNZ() : Boolean
      {
         if(CreateRoleModule.roleId == 0)
         {
            return Unify.currPlayer.p1.charID == 20002;
         }
         return CreateRoleModule.roleId == 20002;
      }
      
      override protected function init() : void
      {
         super.init();
         if(type == 1)
         {
            mainContent.resetBtn.visible = false;
         }
      }
      
      override public function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:McButton = null;
         this.moduleName = "createRole";
         mainContent = getMovieClip("selectRole");
         p1 = getBitmap("1P");
         p2 = getBitmap("2P");
         this.addChild(mainContent);
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            _loc1_ = mainContent["btn" + (int(_loc3_ + 1))];
            if(_loc1_)
            {
               _loc2_ = new McButton();
               _loc2_.buttonmc = _loc1_;
               _loc2_.buttonmc.effect.gotoAndStop(1);
               _loc2_.buttonmc.effect.enabled = false;
               _loc2_.buttonmc.effect.mouseEnabled = false;
               _loc2_.newAddEventListener("event-up",onMoonEvent);
               _loc2_.newAddEventListener("event-over",onMoonOverEvent);
               _loc2_.newAddEventListener("event-out",onMoonOverEvent);
               _loc2_.addEvent();
               _loc2_.isButtonModel = true;
               buttons.push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      private function onMoonOverEvent(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-over")
         {
            _loc2_.buttonmc.effect.gotoAndPlay(1);
         }
         else
         {
            _loc2_.buttonmc.effect.gotoAndStop(1);
         }
      }
      
      private function onMoonEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = null;
         var _loc3_:int = 0;
         if(type == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < buttons.length)
            {
               buttons[_loc3_].removeEvent();
               buttons[_loc3_].addEvent();
               buttons[_loc3_].isButtonModel = true;
               buttons[_loc3_].removeIcon();
               buttons[_loc3_].buttonmc.gotoAndStop(1);
               buttons[_loc3_].buttonmc.effect.gotoAndStop(1);
               _loc3_++;
            }
            _loc2_ = param1.currentTarget as BasicButton;
            _loc2_.addIcon(p1,1,18);
         }
         else
         {
            _loc2_ = param1.currentTarget as BasicButton;
            index += 1;
            if(index == 1)
            {
               _loc2_.addIcon(p1,1,18);
            }
            else
            {
               _loc2_.addIcon(p2,1,18);
               _loc3_ = 0;
               while(_loc3_ < buttons.length)
               {
                  buttons[_loc3_].removeEvent();
                  buttons[_loc3_].isButtonModel = false;
                  _loc3_++;
               }
            }
         }
         _loc2_.removeEvent();
         _loc2_.isButtonModel = false;
         _loc2_.buttonmc.gotoAndStop(3);
         _loc2_.buttonmc.effect.gotoAndStop(1);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         index = 0;
         _loc1_ = 0;
         while(_loc1_ < buttons.length)
         {
            buttons[_loc1_].removeEvent();
            buttons[_loc1_].addEvent();
            buttons[_loc1_].isButtonModel = true;
            buttons[_loc1_].removeIcon();
            buttons[_loc1_].buttonmc.gotoAndStop(1);
            _loc1_++;
         }
      }
      
      public function get data() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:CreateRoleVo = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < buttons.length)
         {
            if(buttons[_loc3_].hasIcon)
            {
               _loc2_ = Unify.vo(_loc3_ + 1,"CreateRole.xml");
               if(buttons[_loc3_].getIcon() == p1)
               {
                  _loc1_.unshift(_loc2_.roleID);
               }
               else
               {
                  _loc1_.push(_loc2_.roleID);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function createCartoon() : void
      {
         var _loc1_:String = "cartoon";
         if(CreateRoleModule.isYT)
         {
            _loc1_ = "cartoon_3";
         }
         else if(CreateRoleModule.isNZ)
         {
            _loc1_ = "cartoon_4";
         }
         cartoon = getMovieClip(_loc1_);
         this.addChild(cartoon);
         cartoon.gotoAndStop(1);
      }
      
      public function get cartoonmc() : MovieClip
      {
         return cartoon;
      }
      
      public function get isSelectComplete() : Boolean
      {
         if(type == 1 && data.length == 1)
         {
            return true;
         }
         if(type == 2 && data.length == 2)
         {
            return true;
         }
         return false;
      }
      
      public function getSaveNum() : int
      {
         return saveNum;
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicButton = null;
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.newRemoveEventListener("event-up",onMoonEvent);
            _loc1_.newRemoveEventListener("event-over",onMoonOverEvent);
            _loc1_.newRemoveEventListener("event-out",onMoonOverEvent);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         buttons.length = 0;
         buttons = null;
         super.destroy();
      }
   }
}

