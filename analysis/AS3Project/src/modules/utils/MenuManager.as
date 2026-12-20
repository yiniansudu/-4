package modules.utils
{
   import com.game.utils.Singleton;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import modules.utils.prop.Prop;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class MenuManager extends Singleton
   {
      
      private static var instance:TipsManager;
      
      public static const FOLLOW:String = "follow";
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "donw";
      
      public static const LEFT:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const CENTER:String = "center";
      
      public static const BACKPACK:String = "backpack";
      
      public static const HORSEFEED:String = "horsefeed";
      
      public static const FEATHER:String = "feather";
      
      public static const UNION_DEC_UP:String = "UNION_DEC_UP";
      
      public static const UNION_DEC_DOWN:String = "UNION_DEC_DOWN";
      
      public static const ROLE_PK:String = "ROLE_PK";
      
      public var backFunction:Function;
      
      private var host:DisplayObject;
      
      private var menu:BasicMenu;
      
      private var str:String;
      
      private var type:String;
      
      private var mousePos:Point;
      
      public function MenuManager()
      {
         super();
      }
      
      public static function getIns() : MenuManager
      {
         return Singleton.getIns(MenuManager);
      }
      
      public function removeMenu() : void
      {
         if(host && host.stage)
         {
            host.stage.removeEventListener("mouseMove",onFollowMouse);
            host.stage.removeEventListener("mouseMove",onFollowMouseRole);
         }
         if(menu)
         {
            menu.newRemoveEventListener("change",onMenuHandler);
            menu.removeFromParent(true);
         }
         mousePos = null;
         menu = null;
         backFunction = null;
      }
      
      public function backpackMenu(param1:DisplayObject, param2:Prop, param3:String = "backpack") : void
      {
         this.host = param1;
         removeMenu();
         menu = new BackpackMenu(param2,param3);
         menu.newAddEventListener("change",onMenuHandler);
         param1.stage.addChild(menu);
         setTipsSeat();
         param1.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      public function commonMenu(param1:DisplayObject, param2:Class, param3:Array = null) : void
      {
         this.host = param1;
         removeMenu();
         this.mousePos = new Point(param1.parent.mouseX,param1.parent.mouseY);
         menu = new CommonMenu(param2,param3);
         menu.newAddEventListener("change",onMenuHandler);
         param1.stage.addChild(menu);
         setTipsSeat();
         param1.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      public function clickRoleMenu(param1:DisplayObject, param2:String = "backpack") : void
      {
         this.host = param1;
         removeMenu();
         menu = new BackpackMenu(null,param2);
         menu.name = "menu";
         menu.newAddEventListener("change",onMenuHandler);
         param1.stage.addChild(menu);
         setTipsSeatRole();
         param1.stage.addEventListener("mouseMove",onFollowMouseRole);
      }
      
      public function lookPersonMenu(param1:DisplayObject, param2:Array = null) : void
      {
         removeMenu();
         this.host = param1;
         this.mousePos = new Point(param1.parent.mouseX,param1.parent.mouseY);
         menu = new CommonMenu(null,param2 || ["个人资料","个人展览"],param1);
         menu.newAddEventListener("change",onMenuHandler);
         param1.stage.addChild(menu);
         setTipsSeat();
         param1.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      private function onMenuHandler(param1:MoonEvent) : void
      {
         if(backFunction != null)
         {
            backFunction(param1.data);
            removeMenu();
         }
      }
      
      protected function setTipsSeat() : void
      {
         var _loc2_:Point = null;
         var _loc1_:Number = NaN;
         var _loc3_:int = 0;
         if(mousePos == null)
         {
            _loc2_ = host.parent.localToGlobal(new Point(host.x,host.y));
            menu.x = _loc2_.x + host.width / 2;
            menu.y = _loc2_.y + host.height / 2;
            _loc1_ = host.height;
         }
         else
         {
            _loc2_ = host.parent.localToGlobal(new Point(mousePos.x,mousePos.y));
            menu.x = _loc2_.x - 5;
            menu.y = _loc2_.y - 5;
            _loc1_ = 0;
         }
         if(menu.y + menu.height > 590)
         {
            menu.y = _loc2_.y + host.height / 2 - menu.height;
         }
         if(menu.x + menu.width > 940)
         {
            menu.x = 940 - menu.width;
         }
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(menu == null || host == null || host.parent == null)
         {
            removeMenu();
            return;
         }
         if(checkIsOutSide(host))
         {
            setTipsSeat();
         }
         else if(checkIsOutSide(menu))
         {
            setTipsSeat();
         }
         else
         {
            removeMenu();
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         if(param1.mouseX > 0 && param1.mouseX < param1.width)
         {
            if(param1.mouseY > 0 && param1.mouseY < param1.height)
            {
               return true;
            }
         }
         return false;
      }
      
      protected function setTipsSeatRole() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Point = host.parent.localToGlobal(new Point(host.x,host.y));
         menu.x = _loc1_.x + 45;
         menu.y = _loc1_.y - 65;
         if(menu.y + menu.height > 590)
         {
            menu.y = _loc1_.y - 65 - menu.height;
         }
      }
      
      protected function onFollowMouseRole(param1:MouseEvent) : void
      {
         if(host && checkIsOutSideRole(host))
         {
            setTipsSeatRole();
         }
         else if(!(menu && checkIsOutSideRole(menu)))
         {
            removeMenu();
         }
      }
      
      private function checkIsOutSideRole(param1:DisplayObject) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 is BasicMenu)
         {
            if(param1.mouseX > 0 && param1.mouseX < param1.width)
            {
               if(param1.mouseY > 0 && param1.mouseY < param1.height)
               {
                  return true;
               }
            }
         }
         else
         {
            _loc4_ = -1 * param1.width / 2;
            _loc5_ = -1 * param1.height;
            _loc2_ = param1.width / 2;
            _loc3_ = param1.height;
            if(param1.mouseX > _loc4_ && param1.mouseX < _loc2_)
            {
               if(param1.mouseY > _loc5_ && param1.mouseY < _loc3_)
               {
                  return true;
               }
            }
         }
         return false;
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.managers.NewGuidManager;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.backPack.DirectItemUse;
import org.moon.TextManager;
import org.moon.basic.BasicButton;
import org.moon.basic.BasicContent;
import org.moon.event.MoonEvent;
import org.moon.utils.Scale9Image;

class BasicMenu extends BasicContent
{
   
   public static const CHANGE:String = "change";
   
   protected var background:Scale9Image;
   
   protected var buttons:Vector.<BasicButton> = new Vector.<BasicButton>();
   
   public function BasicMenu()
   {
      super();
   }
   
   override protected function render() : void
   {
      background = MaterialManager.getIns().getScale9Image("menu_background");
      this.addChild(background);
   }
   
   override public function dispose() : void
   {
      this.removeChildAll(0,-1,true);
      background = null;
      if(buttons)
      {
         buttons.length = 0;
         buttons = null;
      }
      super.dispose();
   }
}

class BackpackMenu extends BasicMenu
{
   
   protected var itemType:String;
   
   protected var type:int;
   
   protected var local:String;
   
   protected var prop:Prop;
   
   public function BackpackMenu(param1:Prop, param2:String = "backpack")
   {
      super();
      if(param1)
      {
         this.prop = param1;
         this.itemType = param1.itemType;
         this.type = param1.type;
      }
      this.local = param2;
   }
   
   override protected function render() : void
   {
      var _loc6_:Array = null;
      var _loc3_:Object = null;
      var _loc1_:String = null;
      _loc3_ = null;
      var _loc5_:int = 0;
      var _loc2_:BasicButton = null;
      var _loc4_:MovieClip = null;
      super.render();
      background.width = 130;
      background.height = 130;
      _loc6_ = [];
      if(local == "backpack")
      {
         if(itemType == "equipment")
         {
            _loc6_.push(1,2);
            if(NewGuidManager.getIns().isVer2)
            {
               _loc3_ = NewGuidManager.getIns().getCurr();
               if(_loc3_ && _loc3_.id == 1)
               {
                  _loc6_.length = 1;
               }
            }
         }
         else if(itemType == "fashion")
         {
            _loc1_ = Unify.getTimeString(prop.itemVo.startTime + prop.itemVo.time);
            if(prop.itemVo.time != -1 && _loc1_ == "-1")
            {
               _loc6_.push(5);
            }
            else if(prop.itemVo.time == -1)
            {
               _loc6_.push(1);
            }
            else
            {
               _loc6_.push(1,5);
            }
            _loc6_.push(2);
         }
         else if(itemType == "item")
         {
            _loc6_.push(3,2);
            if(prop.propVo.batch == 1)
            {
               _loc6_.push(12);
            }
            else if(prop.propVo.batch != 2 && prop.propVo.resolveId > 0)
            {
               _loc6_.push(6);
            }
            if(DirectItemUse.supports(prop.propVo))
            {
               _loc6_.push(13);
            }
            if(prop.propVo.isResolve)
            {
               _loc6_.push(6);
            }
            if(NewGuidManager.getIns().isVer2 && prop.itemVo.id == 198000001)
            {
               _loc3_ = NewGuidManager.getIns().getCurr();
               if(_loc3_ && _loc3_.id == 62)
               {
                  _loc6_.length = 1;
               }
            }
         }
         else if(itemType == "amulet")
         {
            _loc6_.push(1,6,2);
         }
         else if(itemType == "soul")
         {
            _loc6_.push(1,2);
         }
         if(_loc6_.indexOf(2) < 0)
         {
            _loc6_.push(2);
         }
      }
      else if(local == "horsefeed")
      {
         _loc6_.push(4);
      }
      else if(local == "feather")
      {
         _loc6_.push(1);
         if(prop.featherVo.resolveNum > 0)
         {
            _loc6_.push(6);
         }
      }
      else if(local == "UNION_DEC_UP")
      {
         _loc6_.push(7);
      }
      else if(local == "UNION_DEC_DOWN")
      {
         _loc6_.push(8);
      }
      else if(local == "ROLE_PK")
      {
         _loc6_.push(11,9);
         if(CommonConfig.hasSocial == 1)
         {
            _loc6_.push(10);
         }
      }
      _loc5_ = 0;
      while(_loc5_ < _loc6_.length)
      {
         _loc2_ = new BasicButton();
         _loc2_.setSkin("button-movieclip",MaterialManager.getIns().getMovieClip("menu_button_background"),true);
         this.addChild(_loc2_);
         _loc2_.x = background.width - _loc2_.width >> 1;
         _loc2_.y = 24 + (_loc2_.height + 11) * _loc5_;
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-up",onMouseHandler);
         _loc4_ = MaterialManager.getIns().getMovieClip("menu_button_text");
         _loc2_.addIcon(_loc4_);
         _loc2_.name = String(_loc6_[_loc5_]);
         _loc4_.gotoAndStop(_loc6_[_loc5_]);
         buttons.push(_loc2_);
         _loc5_++;
      }
      if(prop)
      {
         if(itemType == "item")
         {
            if(prop.propVo.isUse == 0)
            {
               buttons[0].buttonIsEnabled(false);
            }
         }
         if(itemType == "equipment" && type == 1)
         {
            buttons[0].buttonIsEnabled(false);
         }
         if(prop.propType == 99)
         {
            buttons[0].buttonIsEnabled(true);
         }
         if(prop.fashionVo)
         {
            if(prop.fashionVo.isRenew == -1)
            {
               if(buttons.length == 3)
               {
                  buttons[1].buttonIsEnabled(false);
               }
               if(buttons.length == 2)
               {
                  buttons[0].buttonIsEnabled(false);
               }
            }
         }
      }
      background.height = _loc2_.y + _loc2_.height + 20;
   }
   
   protected function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc2_:BasicButton = param1.currentTarget as BasicButton;
      this.newDispatchEvent("change",_loc2_.name);
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:BasicButton = null;
      this.removeChildAll(0,-1,true);
      background = null;
      if(buttons)
      {
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.newRemoveEventListener("event-up",onMouseHandler);
            _loc2_++;
         }
         buttons.length = 0;
         buttons = null;
      }
      super.dispose();
   }
}

class CommonMenu extends BasicMenu
{
   
   private var newClass:Class;
   
   private var total:int;
   
   private var frames:Array;
   
   private var host:Object;
   
   public function CommonMenu(param1:Class, param2:Array, param3:Object = null)
   {
      var _loc4_:MovieClip = null;
      super();
      this.newClass = param1;
      this.host = param3;
      this.newClass = param1;
      if(param1 != null)
      {
         _loc4_ = new param1();
         total = _loc4_.totalFrames;
      }
      if(param2 != null)
      {
         this.frames = param2;
         total = param2.length;
      }
   }
   
   override protected function render() : void
   {
      var _loc7_:Array = null;
      var _loc6_:int = 0;
      var _loc2_:BasicButton = null;
      var _loc3_:MovieClip = null;
      var _loc1_:int = 0;
      var _loc4_:TextField = null;
      var _loc5_:Number = NaN;
      super.render();
      background.width = 130;
      background.height = 130;
      _loc7_ = new Array(total);
      _loc6_ = 0;
      while(_loc6_ < _loc7_.length)
      {
         _loc2_ = new BasicButton();
         _loc2_.setSkin("button-movieclip",MaterialManager.getIns().getMovieClip("menu_button_background"),true);
         this.addChild(_loc2_);
         _loc2_.x = background.width - _loc2_.width >> 1;
         _loc2_.y = 24 + (_loc2_.height + 11) * _loc6_;
         _loc2_.isButtonModel = true;
         _loc2_.newAddEventListener("event-up",onMouseHandler);
         if(newClass)
         {
            _loc3_ = new newClass();
            _loc2_.addIcon(_loc3_);
            _loc1_ = _loc6_ + 1;
            if(frames != null)
            {
               _loc1_ = int(frames[_loc6_]);
            }
            _loc2_.name = String(_loc1_);
            _loc3_.gotoAndStop(_loc1_);
         }
         else
         {
            _loc4_ = TextManager.createTextField(0,0,100,26,"center",18,16777215,true);
            _loc4_.text = frames[_loc6_];
            _loc5_ = _loc2_.width - _loc4_.width >> 1;
            _loc2_.addIcon(_loc4_,_loc5_,5);
            _loc2_.name = String(_loc6_);
         }
         buttons.push(_loc2_);
         _loc6_++;
      }
      background.height = _loc2_.y + _loc2_.height + 20;
   }
   
   protected function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc2_:BasicButton = param1.currentTarget as BasicButton;
      this.newDispatchEvent("change",_loc2_.name);
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:BasicButton = null;
      this.removeChildAll(0,-1,true);
      background = null;
      if(buttons)
      {
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.newRemoveEventListener("event-up",onMouseHandler);
            _loc2_++;
         }
         buttons.length = 0;
         buttons = null;
      }
      super.dispose();
   }
}
