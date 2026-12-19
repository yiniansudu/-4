package org.moon
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.configs.LevelConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import utils.ColorConst;
   
   public class TipsManager
   {
      
      private static var instance:TipsManager;
      
      public static const FOLLOW:String = "follow";
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "donw";
      
      public static const LEFT:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const BACKPACK:String = "backpack";
      
      public static const BODY:String = "body";
      
      public static const MALL:String = "mall";
      
      private var host:DisplayObject;
      
      private var basicTips:*;
      
      private var str:String;
      
      private var type:String;
      
      private var bossTipView:MovieClip;
      
      public function TipsManager()
      {
         super();
      }
      
      public static function getIns() : TipsManager
      {
         if(instance == null)
         {
            instance = new TipsManager();
         }
         return instance;
      }
      
      public static function white(param1:String) : String
      {
         return "<font color=\'#ffffff\'>" + param1 + "</font>";
      }
      
      public static function common(param1:String) : String
      {
         return "<font color=\'#5F1E05\'>" + param1 + "</font>";
      }
      
      public static function red(param1:String) : String
      {
         return "<font color=\'#ff0000\'>" + param1 + "</font>";
      }
      
      public static function green(param1:String) : String
      {
         return "<font color=\'#00ff00\'>" + param1 + "</font>";
      }
      
      public static function bule(param1:String) : String
      {
         return "<font color=\'#0099FF\'>" + param1 + "</font>";
      }
      
      public static function purple(param1:String) : String
      {
         return "<font color=\'#9933CC\'>" + param1 + "</font>";
      }
      
      public static function yellow(param1:String) : String
      {
         return "<font color=\'#ffff00\'>" + param1 + "</font>";
      }
      
      public static function orange(param1:String) : String
      {
         return "<font color=\'#FF7800\'>" + param1 + "</font>";
      }
      
      public static function black(param1:String) : String
      {
         return "<font color=\'#000000\'>" + param1 + "</font>";
      }
      
      public static function gray(param1:String) : String
      {
         return "<font color=\'#999999\'>" + param1 + "</font>";
      }
      
      public static function rank1(param1:String) : String
      {
         return "<font color=\'#FFFF00\'>" + param1 + "</font>";
      }
      
      public static function rank2(param1:String) : String
      {
         return "<font color=\'#FFFFFF\'>" + param1 + "</font>";
      }
      
      public static function rank3(param1:String) : String
      {
         return "<font color=\'#E6A269\'>" + param1 + "</font>";
      }
      
      public static function setColor(param1:String, param2:*) : String
      {
         return selectColor(param1,param2);
      }
      
      public static function align(param1:String, param2:String = "center") : String
      {
         return "<p align=\'" + param2 + "\'>" + param1 + "</p>";
      }
      
      public static function line(param1:String, param2:* = 0) : String
      {
         return "<textformat leading=\'" + param2 + "\'>" + param1 + "</textformat>";
      }
      
      public static function selectColor(param1:String, param2:*) : String
      {
         if(param2 > 0)
         {
            param2 = ColorConst.string(param2);
         }
         return "<font color=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function setFontSize(param1:String, param2:int = 14) : String
      {
         return "<font size=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function setBr(param1:String, param2:int = 14) : String
      {
         return "<font\'>" + param1.substr(0,param2) + "<br>" + param1.substr(param2) + "</font>";
      }
      
      public function removeTips() : void
      {
         if(host && host.stage)
         {
            host.stage.removeEventListener("mouseMove",onFollowMouse);
         }
         if(basicTips)
         {
            try
            {
               basicTips.removeFromParent(true);
            }
            catch(error:Error)
            {
               if(basicTips.parent)
               {
                  basicTips.parent.removeChild(basicTips);
               }
            }
         }
         basicTips = null;
      }
      
      private function addStageAndAddEvent() : void
      {
         if(basicTips)
         {
            host.stage.addChild(basicTips);
            setTipsSeat();
            host.stage.addEventListener("mouseMove",onFollowMouse);
         }
      }
      
      public function showSimple(param1:String, param2:DisplayObject, param3:String = "follow") : void
      {
         this.host = param2;
         this.type = param3;
         removeTips();
         basicTips = new SimpleTips(param1);
         addStageAndAddEvent();
      }
      
      public function showSimpleHtml(param1:String, param2:DisplayObject, param3:String = "follow") : void
      {
         param1 = TipsManager.white(param1);
         showSimple(param1,param2,param3);
      }
      
      public function showSimpleById(param1:int, param2:DisplayObject, param3:String = "follow") : void
      {
         str = TipsManager.white(ItemVoManager.getIns().getTipsContentById(param1));
         showSimple(str,param2);
      }
      
      public function showSimpleCustom(param1:MovieClip, param2:DisplayObject, param3:String = "follow") : void
      {
         this.host = param2;
         this.type = param3;
         removeTips();
         basicTips = new SimpleCustomTips(param1);
         addStageAndAddEvent();
      }
      
      public function showBossTip(param1:DisplayObject, param2:LevelConfigVO, param3:String = "follow") : void
      {
         var _loc5_:TextField = null;
         var _loc6_:TextField = null;
         var _loc4_:TextField = null;
         this.host = param1;
         this.type = param3;
         removeTips();
         if(!bossTipView)
         {
            bossTipView = MaterialManager.getIns().getMovieClip("boss_tip");
            _loc5_ = TextManager.createTextField(51,23,144,30,"center",22,16775309,true);
            _loc6_ = TextManager.createTextField(31,103,99,25,"left",18,16777215,true);
            _loc4_ = TextManager.createTextMultiline(31,177,198,80,18,16777215,true);
            bossTipView.txtName = _loc5_;
            bossTipView.txtBoss = _loc6_;
            bossTipView.txtItem = _loc4_;
            bossTipView.addChild(_loc5_);
            bossTipView.addChild(_loc6_);
            bossTipView.addChild(_loc4_);
            _loc5_.filters = Unify.glowFilter();
         }
         _loc5_ = bossTipView.txtName;
         _loc6_ = bossTipView.txtBoss;
         _loc4_ = bossTipView.txtItem;
         _loc5_.text = param2.name;
         _loc6_.text = param2.bossName;
         _loc4_.text = param2.dropName;
         basicTips = new SimpleCustomTips(bossTipView);
         addStageAndAddEvent();
      }
      
      public function ShowPropTips(param1:Prop, param2:DisplayObject, param3:String = "backpack", param4:UserVO = null) : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = new BackpackTips(param1,param3,param4);
         addStageAndAddEvent();
      }
      
      public function ShowCommonTips(param1:*, param2:DisplayObject) : void
      {
         this.host = param2;
         this.type = "follow";
         removeTips();
         basicTips = param1;
         addStageAndAddEvent();
      }
      
      public function getshowSimple(param1:String) : SimpleTips
      {
         return new SimpleTips(param1);
      }
      
      protected function setTipsSeat() : void
      {
         var _loc1_:Point = host.parent.localToGlobal(new Point(host.x,host.y));
         switch(type)
         {
            case "follow":
               basicTips.x = host.stage.mouseX + 5 * 3;
               basicTips.y = host.stage.mouseY + 5 * 3;
               if(host.stage.mouseX + basicTips.width > 940)
               {
                  basicTips.x = host.stage.mouseX - basicTips.width - 5;
               }
               if(host.stage.mouseY + basicTips.height > 590)
               {
                  basicTips.y = 590 - basicTips.height;
               }
               break;
            case "up":
               basicTips.x = _loc1_.x + (host.width - basicTips.width >> 1);
               basicTips.y = _loc1_.y - basicTips.height - 5;
               break;
            case "donw":
               basicTips.x = _loc1_.x + (host.width - basicTips.width >> 1);
               basicTips.y = _loc1_.y + host.height + 5;
               break;
            case "left":
               basicTips.x = _loc1_.x - basicTips.width;
               basicTips.y = _loc1_.y;
               break;
            case "right":
               basicTips.x = _loc1_.x + host.width;
               basicTips.y = _loc1_.y;
         }
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(host && !host.parent)
         {
            return;
         }
         if(checkIsOutSide(host) && host.stage)
         {
            setTipsSeat();
         }
         else
         {
            if(host.stage)
            {
               host.stage.removeEventListener("mouseMove",onFollowMouse);
            }
            if(basicTips)
            {
               try
               {
                  basicTips.removeFromParent(true);
               }
               catch(error:Error)
               {
                  basicTips.parent.removeChild(basicTips);
               }
               basicTips = null;
            }
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         var _loc2_:Rectangle = null;
         if(param1.mouseX > -2 && param1.mouseX < param1.width + 2)
         {
            if(param1.mouseY > -2 && param1.mouseY < param1.height + 2)
            {
               return true;
            }
         }
         if(param1.name.indexOf("checkBound") > -1)
         {
            _loc2_ = param1.getBounds(null);
            return _loc2_.contains(param1.mouseX,param1.mouseY);
         }
         return false;
      }
   }
}

