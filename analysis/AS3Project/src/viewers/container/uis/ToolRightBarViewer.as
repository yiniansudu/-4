package viewers.container.uis
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import viewers.component.ViewerBasic;
   
   public class ToolRightBarViewer extends ViewerBasic
   {
      
      public static const BTN_ZSLB:String = "btn_zslb";
      
      public static const BTN_WORLD:String = "btn_sj";
      
      public static const BTN_VIP:String = "btn_vip";
      
      public static const BTN_SCDL:String = "btn_shouchong";
      
      public static const BTN_QTDL:String = "btn_qtdl";
      
      public static const BTN_BWLH:String = "btn_bwlh";
      
      public static const BTN_CZHK:String = "btn_czhk";
      
      public static const BTN_YXZB:String = "btn_yxzb";
      
      public static const BTN_ZQLB:String = "btn_zqlb";
      
      public static const BTN_QDLB:String = "btn_qdlb";
      
      public static const BTN_WYQD:String = "btn_wyqd";
      
      public static const BTN_SJLJS:String = "btn_sjljs";
      
      public static const BTN_FWSJ:String = "btn_fwsj";
      
      private var _mc1:MovieClip;
      
      private var lightDic:Dictionary = new Dictionary();
      
      public var btnnames:Array = [];
      
      public var btnnames2:Array = [];
      
      private var lights:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      public function ToolRightBarViewer()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = _ass.getClass("toolTop","toolRight");
         _mc1 = new _loc1_();
         _mc1.x = 940 - _mc1.width;
         _mc1.y = 20;
         addChild(_mc1);
         btnnames.push("btn_sj","btn_vip","btn_czhk");
         LocalHold.showMsg("取消专属礼包 btnnames2.push(\"btn_zslb\");");
         updatebtn();
      }
      
      public function get rightTool() : MovieClip
      {
         return _mc1;
      }
      
      public function pushBtn(param1:String) : void
      {
         var _loc2_:int = int(btnnames.indexOf(param1));
         if(_loc2_ == -1)
         {
            btnnames.push(param1);
         }
      }
      
      public function pushBtn2(param1:String) : void
      {
         pushBtn(param1);
      }
      
      public function unshiftBtn(param1:String) : void
      {
         var _loc2_:int = int(btnnames.indexOf(param1));
         if(_loc2_ == -1)
         {
            btnnames.unshift(param1);
         }
      }
      
      public function removeBtn(param1:String) : void
      {
         var _loc2_:int = int(btnnames.indexOf(param1));
         if(_loc2_ >= 0)
         {
            btnnames.splice(_loc2_,1);
         }
      }
      
      public function removeBtn2(param1:String) : void
      {
         removeBtn(param1);
      }
      
      public function getButton(param1:String) : SimpleButton
      {
         return _mc1[param1] as SimpleButton;
      }
      
      public function updatebtn() : void
      {
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc2_:DisplayObject = null;
         var _loc4_:MovieClip = null;
         var _loc1_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < _mc1.numChildren)
         {
            _mc1.getChildAt(_loc9_).visible = false;
            _loc9_++;
         }
         trace(btnnames);
         var _loc8_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < btnnames.length)
         {
            _loc5_ = String(btnnames[_loc3_]);
            _loc9_ = 0;
            while(_loc9_ < _mc1.numChildren)
            {
               _loc2_ = _mc1.getChildAt(_loc9_);
               if(_loc2_.name == _loc5_)
               {
                  _loc2_.visible = true;
                  if(++_loc8_ > 6)
                  {
                     if(_loc8_ == 6 + 1)
                     {
                        _loc1_ = _loc2_.height;
                     }
                     _loc2_.x = 20;
                     _loc2_.y = _loc1_;
                     _loc1_ = _loc2_.y + _loc2_.height;
                  }
                  else
                  {
                     _loc2_.x = 96;
                     _loc2_.y = _loc1_;
                     _loc1_ = _loc2_.y + _loc2_.height;
                  }
               }
               _loc9_++;
            }
            _loc3_++;
         }
         _loc1_ = 0;
         _loc3_ = 0;
         while(_loc3_ < btnnames2.length)
         {
            _loc5_ = String(btnnames2[_loc3_]);
            _loc9_ = 0;
            while(_loc9_ < _mc1.numChildren)
            {
               _loc2_ = _mc1.getChildAt(_loc9_);
               if(_loc2_.name == _loc5_)
               {
                  _loc2_.visible = true;
                  _loc2_.x = 20;
                  _loc2_.y = _loc1_;
                  _loc1_ = _loc2_.y + _loc2_.height;
               }
               _loc9_++;
            }
            _loc3_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _mc1.numChildren)
         {
            _loc2_ = _mc1.getChildAt(_loc9_);
            _loc3_ = 0;
            while(_loc3_ < lights.length)
            {
               _loc4_ = lights[_loc3_];
               if(_loc2_.name == _loc4_.data)
               {
                  _loc4_.visible = true;
                  _loc4_.x = _loc2_.x;
                  _loc4_.y = _loc2_.y;
               }
               _loc3_++;
            }
            _loc9_++;
         }
      }
      
      public function setBtnLight(param1:Object) : void
      {
         var _loc5_:MovieClip = null;
         var _loc4_:Class = null;
         var _loc2_:int = 0;
         if(param1.state == "removeAll")
         {
            for(var _loc3_ in lightDic)
            {
               _loc5_ = lightDic[_loc3_];
               if(_mc1.contains(_loc5_))
               {
                  _mc1.removeChild(_loc5_);
               }
            }
            lights.length = 0;
            return;
         }
         if(lightDic[param1.type] == null)
         {
            _loc4_ = _ass.getClass("toolTop","btn_light");
            lightDic[param1.type] = new _loc4_();
         }
         _loc5_ = lightDic[param1.type];
         _loc5_.data = param1.type;
         if(param1.state == "add")
         {
            _loc2_ = int(btnnames.indexOf(param1.type));
            if(_loc2_ != -1)
            {
               _mc1.addChildAt(_loc5_,0);
               lights.push(_loc5_);
            }
            else
            {
               _loc2_ = int(btnnames2.indexOf(param1.type));
               if(_loc2_ != -1)
               {
                  _mc1.addChildAt(_loc5_,0);
                  lights.push(_loc5_);
               }
            }
         }
         else if(_mc1.contains(_loc5_))
         {
            _mc1.removeChild(_loc5_);
            if(lights.indexOf(_loc5_) > 0)
            {
               lights.slice(lights.indexOf(_loc5_),1);
            }
         }
      }
      
      public function hasInBtnNames(param1:String) : Boolean
      {
         if(btnnames.indexOf(param1) != -1)
         {
            return true;
         }
         return btnnames2.indexOf(param1) != -1;
      }
      
      public function hide(param1:Boolean) : void
      {
         this.visible = param1;
      }
   }
}

