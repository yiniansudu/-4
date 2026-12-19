package modules.utils
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TipsVo;
   import modules.ApplicationFacade;
   import org.moon.AutoWarnBar;
   import org.moon.ScrollBar;
   import org.moon.TextManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McScrollTextBar;
   import org.moon.sun.McTabBar;
   import org.moon.utils.Scale9Image;
   
   public class CreateComponent
   {
      
      public static var autoWarnBar:AutoWarnBar;
      
      public static var autoWarnBars:Array = [];
      
      public static var moduleTopLayer:Sprite = new Sprite();
      
      public function CreateComponent()
      {
         super();
      }
      
      public static function white(param1:String) : String
      {
         return "<font color=\'#ffffff\'>" + param1 + "</font>";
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
         return "<font color=\'#000ff\'>" + param1 + "</font>";
      }
      
      public static function yellow(param1:String) : String
      {
         return "<font color=\'#ffff00\'>" + param1 + "</font>";
      }
      
      public static function createWarnBar(param1:String = "有事说事", param2:int = -1, param3:Boolean = false) : WarnBar
      {
         if(param2 > 0)
         {
            param1 = ItemVoManager.getIns().getTipsContentById(param2);
         }
         var _loc5_:WarnBar = new WarnBar();
         var _loc4_:String = param1;
         if(param1.split("<font color=").length != 2)
         {
            _loc4_ = white(param1);
         }
         _loc5_.label = _loc4_;
         _loc5_.isShowTips = param3;
         moduleTopLayer.addChild(_loc5_);
         return _loc5_;
      }
      
      public static function closeAutoWarnBar() : void
      {
         var _loc1_:AutoWarnBar = null;
         if(autoWarnBar)
         {
            autoWarnBar.removeFromParent(true);
            autoWarnBar = null;
         }
         while(autoWarnBars.length > 0)
         {
            _loc1_ = autoWarnBars.shift();
            _loc1_.removeFromParent(true);
         }
      }
      
      public static function createAutoWarnBar(param1:String = "有事说事", param2:int = 3, param3:int = -1, param4:Boolean = false, param5:int = 0) : void
      {
         var tipsVo:TipsVo;
         var viewer:AutoWarnBar;
         var len:int;
         var i:int;
         var v:AutoWarnBar;
         var str:String = param1;
         var time:int = param2;
         var id:int = param3;
         var isHasBg:Boolean = param4;
         var oy:int = param5;
         if(autoWarnBars.length > 10)
         {
            return;
         }
         if(id > 0)
         {
            tipsVo = ItemVoManager.getIns().getTipsVoById(id);
            if(tipsVo)
            {
               str = tipsVo.contentText;
               time = tipsVo.time;
            }
            else
            {
               str = "找不到配置";
            }
         }
         viewer = new AutoWarnBar();
         if(str.split("<font color=").length >= 2)
         {
            viewer.label = str;
         }
         else
         {
            viewer.label = white(str);
         }
         viewer.start(time);
         if(isHasBg)
         {
            viewer.addScreenWall();
         }
         viewer.y += oy;
         moduleTopLayer.addChild(viewer);
         if(time == -1)
         {
            autoWarnBar = viewer;
            return;
         }
         autoWarnBars.push(viewer);
         len = autoWarnBars.length - 1;
         i = len;
         while(i >= 0)
         {
            v = autoWarnBars[i];
            v.y = oy - v.height * (len - i);
            i = i - 1;
         }
         setTimeout(function():void
         {
            var _loc1_:AutoWarnBar = autoWarnBars.shift();
            if(_loc1_)
            {
               _loc1_.start(1);
            }
         },1500);
      }
      
      public static function createMask(param1:int = 3) : void
      {
         closeAutoWarnBar();
         autoWarnBar = new AutoWarnBar();
         autoWarnBar.start(param1);
         autoWarnBar.addScreenWall();
         moduleTopLayer.addChild(autoWarnBar);
         autoWarnBar.hideTextBg();
      }
      
      public static function createInputTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0) : TextField
      {
         var _loc10_:TextField = createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc10_.selectable = true;
         _loc10_.mouseEnabled = true;
         _loc10_.type = "input";
         return _loc10_;
      }
      
      public static function createInputTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0) : TextField
      {
         var _loc10_:TextField = createInputTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc10_.wordWrap = true;
         return _loc10_;
      }
      
      public static function createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0) : TextField
      {
         var _loc10_:GlowFilter = null;
         var _loc14_:Class = MaterialManager.getIns().getClass("Font1");
         var _loc12_:Font = new _loc14_();
         Font.registerFont(_loc14_);
         var _loc11_:TextField = new TextField();
         _loc11_.selectable = false;
         _loc11_.mouseEnabled = false;
         _loc11_.autoSize = param5;
         _loc11_.embedFonts = true;
         _loc11_.x = param1;
         _loc11_.y = param2;
         _loc11_.width = param3;
         _loc11_.height = param4;
         var _loc13_:TextFormat = new TextFormat();
         _loc13_.font = _loc12_.fontName;
         _loc13_.letterSpacing = 1;
         _loc13_.size = param6;
         _loc13_.color = param7;
         _loc13_.leading = 3;
         _loc11_.defaultTextFormat = _loc13_;
         if(param8)
         {
            _loc10_ = new GlowFilter(param9,1,3,3,4);
            _loc11_.filters = [_loc10_];
         }
         return _loc11_;
      }
      
      public static function createTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:String = "none", param6:int = 14, param7:uint = 16777215, param8:Boolean = true, param9:uint = 0) : TextField
      {
         var _loc10_:TextField = createTextField(param1,param2,param3,param4,"none",param6,param7,param8,param9);
         _loc10_.autoSize = "none";
         _loc10_.multiline = true;
         _loc10_.wordWrap = true;
         return _loc10_;
      }
      
      public static function displayObjectGrey(param1:DisplayObject) : void
      {
         var _loc2_:Array = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
         var _loc3_:ColorMatrixFilter = new ColorMatrixFilter(_loc2_);
         param1.filters = [_loc3_];
      }
      
      public static function createSimpleNpcDialog(param1:String, param2:Function, param3:int) : MovieClip
      {
         var d:TextFormat;
         var bd:BitmapData;
         var b:Bitmap;
         var content:String = param1;
         var okFunc:Function = param2;
         var mcbtnFrame:int = param3;
         var ca:Class = AssetManager.getIns().getClass("ui","mc_npcdialog");
         var mc:MovieClip = new ca();
         var t:TextField = new TextField();
         t.embedFonts = true;
         d = mc.txt_message.defaultTextFormat;
         d.font = "FZCuYuan-M03S";
         t.defaultTextFormat = d;
         mc.txt_message.visible = false;
         t.x = mc.txt_message.x;
         t.y = mc.txt_message.y;
         t.width = mc.txt_message.width;
         t.height = mc.txt_message.height;
         t.multiline = true;
         t.wordWrap = true;
         mc.addChild(t);
         t.filters = mc.txt_message.filters;
         t.selectable = false;
         t.text = content;
         mc.removeChild(mc.txt_message);
         moduleTopLayer.addChild(mc);
         mc.x = 940 / 2;
         mc.y = 590 / 2;
         mc.mcbtn.gotoAndStop(mcbtnFrame);
         mc.mcbtn.mouseEnabled = false;
         mc.btn_close.addEventListener("click",(function():*
         {
            var e:Function;
            return e = function(param1:MouseEvent):void
            {
               mc.parent.removeChild(mc);
               GameData.stage.focus = null;
            };
         })());
         mc.btn_ok.addEventListener("click",(function():*
         {
            var e:Function;
            return e = function(param1:MouseEvent):void
            {
               mc.parent.removeChild(mc);
               okFunc.call();
               GameData.stage.focus = null;
            };
         })());
         bd = new BitmapData(1,1,true,0);
         bd.setPixel32(0,0,0);
         b = new Bitmap(bd);
         b.width = b.height = 2000;
         b.x -= 1000;
         b.y -= 1000;
         mc.addChild(b);
         return mc;
      }
      
      public static function createVarText(param1:MovieClip, param2:String = "left", param3:String = "16", param4:String = "0") : void
      {
         var _loc5_:String = null;
         var _loc8_:int = 0;
         var _loc7_:TextField = null;
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               trace("private var " + _loc5_ + ":TextField;");
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               trace(_loc5_ + "=CreateComponent.createTextField(" + _loc7_.x + "," + _loc7_.y + "," + _loc7_.width + "," + _loc7_.height + ",\'" + param2 + "\'," + param3 + "," + param4 + ",false);");
               trace("this.addChild(" + _loc5_ + ");");
            }
            _loc8_++;
         }
         var _loc6_:String = "";
         _loc8_ = 0;
         while(_loc8_ < param1.numChildren)
         {
            _loc7_ = param1.getChildAt(_loc8_) as TextField;
            if(_loc7_ is TextField)
            {
               _loc5_ = _loc7_.name;
               _loc6_ += _loc5_ + ".text=";
            }
            _loc8_++;
         }
         _loc6_ += "\'8888\'";
         trace(_loc6_);
      }
      
      public static function createRect(param1:int = 10, param2:int = 10, param3:Number = 0, param4:uint = 0) : Sprite
      {
         var _loc5_:Sprite = new Sprite();
         _loc5_.graphics.beginFill(param4,param3);
         _loc5_.graphics.drawRect(0,0,param1,param2);
         return _loc5_;
      }
      
      public static function createTwoProfession(param1:int, param2:int) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc5_:McTabBar = new McTabBar();
         var _loc7_:Array = [];
         _loc7_.push(MaterialManager.getIns().getClass("btn_profession"));
         _loc7_.push(MaterialManager.getIns().getClass("btn_profession"));
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc4_ = new _loc7_[_loc6_]();
            _loc3_ = new McButton();
            _loc4_.x = param1 + _loc6_ * (_loc4_.width + 6);
            _loc4_.y = param2;
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.tabbarIndex = 0;
         return _loc5_;
      }
      
      public static function createScroll(param1:Sprite = null, param2:int = 0, param3:int = 0, param4:int = 100, param5:int = 100, param6:TextField = null, param7:Boolean = true) : ScrollBar
      {
         var _loc8_:ScrollBar = null;
         if(param6)
         {
            _loc8_ = new McScrollTextBar();
         }
         else
         {
            _loc8_ = new ScrollBar();
         }
         _loc8_.setSkin("scroll-up-over",getBitmap("scroll-up-over",param7));
         _loc8_.setSkin("scroll-up-down",getBitmap("scroll-up-down",param7));
         _loc8_.setSkin("scroll-up-up",getBitmap("scroll-up-up",param7));
         _loc8_.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
         _loc8_.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
         _loc8_.setSkin("scroll-bar-down",getScale9Image("scroll-bar-down"));
         _loc8_.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
         _loc8_.setSkin("scroll-down-over",getBitmap("scroll-down-over",param7));
         _loc8_.setSkin("scroll-down-down",getBitmap("scroll-down-down",param7));
         _loc8_.setSkin("scroll-down-up",getBitmap("scroll-down-up",param7));
         if(param6)
         {
            _loc8_.setSize(param4,param5);
            McScrollTextBar(_loc8_).scrollTextTarget = param6;
            _loc8_.x = param6.x + param6.width;
            _loc8_.y = param6.y;
         }
         else
         {
            _loc8_.setSize(param4,param5);
            _loc8_.x = param2;
            _loc8_.y = param3;
            _loc8_.scrollTarget = param1;
         }
         return _loc8_;
      }
      
      public static function createSecondPassWordInput(param1:String, param2:Function, param3:Object = null, param4:String = "") : void
      {
         var warnStr:String = param1;
         var backFunction:Function = param2;
         var data:Object = param3;
         var backType:String = param4;
         var warnBar:WarnBar = CreateComponent.createWarnBar(warnStr);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_SECOND_PASSWORD",backType,"input");
               }
               else if(data)
               {
                  backFunction(data);
               }
               else
               {
                  backFunction();
               }
            };
         })());
      }
      
      public static function getBitmap(param1:String, param2:Boolean = true) : Bitmap
      {
         var _loc5_:Class = null;
         var _loc3_:BitmapData = null;
         var _loc6_:Sprite = null;
         var _loc4_:Bitmap = null;
         if(param2 == true)
         {
            _loc5_ = AssetManager.getIns().getClass("material",param1);
            _loc3_ = new _loc5_();
            return new Bitmap(_loc3_);
         }
         _loc6_ = BasicUI.getRect(20,1);
         _loc4_ = new Bitmap(BasicUI.getBitmapData(_loc6_));
         _loc4_.alpha = 0;
         return _loc4_;
      }
      
      public static function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      public static function createErrAuthUI(param1:Function) : void
      {
         var clickfunc:Function = param1;
         var _ass:AssetManager = AssetManager.getIns();
         var c:Class = _ass.getClass("ui","mc_errAuth");
         var mc:MovieClip = new c();
         moduleTopLayer.addChild(mc);
         mc.btn_see.addEventListener("click",function(param1:*):void
         {
            Unify.openWebByUrl("https://my.4399.com/forums/thread-63124103");
         });
         mc.btn_sure.addEventListener("click",function(param1:*):void
         {
            if(mc.parent && mc.parent.contains(mc))
            {
               mc.parent.removeChild(mc);
            }
            clickfunc && clickfunc();
         });
         mc.x = 940 / 2;
         mc.y = 590 / 2;
      }
      
      public static function createMcButton(param1:String, param2:int, param3:int, param4:Sprite, param5:Function = null, param6:String = "btn") : McButton
      {
         var txt:TextField;
         var label:String = param1;
         var x:int = param2;
         var y:int = param3;
         var parent:Sprite = param4;
         var callBack:Function = param5;
         var name:String = param6;
         var btnMc:McButton = new McButton();
         btnMc.buttonmc = MaterialManager.getIns().getMovieClip("menu_button_background");
         btnMc.buttonmc.x = x;
         btnMc.buttonmc.y = y;
         btnMc.buttonmc.name = name;
         btnMc.isButtonModel = true;
         btnMc.addEvent();
         btnMc.newAddEventListener("event-up",function(param1:MoonEvent):void
         {
            callBack && callBack(param1.currentTarget.buttonmc.name);
         });
         parent.addChild(btnMc.buttonmc);
         txt = TextManager.createTextField(12,6,70,23,"center",16,16770171,true);
         txt.text = label;
         btnMc.buttonmc.addChild(txt);
         return btnMc;
      }
      
      public static function createMcButtonGet(param1:int, param2:int, param3:Sprite, param4:Function = null, param5:String = "btn") : McButton
      {
         var x:int = param1;
         var y:int = param2;
         var parent:Sprite = param3;
         var callBack:Function = param4;
         var name:String = param5;
         var btnMc:McButton = new McButton();
         btnMc.buttonmc = MaterialManager.getIns().getMovieClip("button_get");
         btnMc.buttonmc.x = x;
         btnMc.buttonmc.y = y;
         btnMc.buttonmc.name = name;
         btnMc.isButtonModel = true;
         btnMc.addEvent();
         btnMc.newAddEventListener("event-up",function(param1:MoonEvent):void
         {
            callBack && callBack(param1.currentTarget.buttonmc.name);
         });
         parent.addChild(btnMc.buttonmc);
         return btnMc;
      }
      
      public static function createMcButtonTime(param1:int, param2:int, param3:Sprite, param4:Function = null, param5:Number = 1) : McButton
      {
         var x:int = param1;
         var y:int = param2;
         var parent:Sprite = param3;
         var callBack:Function = param4;
         var scale:Number = param5;
         var btnMc:McButton = new McButton();
         btnMc.buttonmc = MaterialManager.getIns().getMovieClip(scale == 1 ? "button_time" : "button_time_min");
         btnMc.buttonmc.x = x;
         btnMc.buttonmc.y = y - (scale == 1 ? 8 : 4);
         btnMc.isButtonModel = true;
         btnMc.addEvent();
         btnMc.newAddEventListener("event-up",function(param1:MoonEvent):void
         {
            callBack && callBack();
         });
         parent.addChild(btnMc.buttonmc);
         return btnMc;
      }
   }
}

