package modules.activity.view
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropList;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ActivityChildView extends BasicView
   {
      
      protected var btnlqlb:McButton;
      
      protected var btnlqlb1:McButton;
      
      protected var btnlqlb2:McButton;
      
      protected var btnlqlb3:McButton;
      
      protected var btnlqlb4:McButton;
      
      protected var btnlqlb5:McButton;
      
      protected var btnlqdhm:McButton;
      
      protected var btns:Vector.<McButton>;
      
      protected var vo:ActivityVo;
      
      protected var icon:Bitmap;
      
      protected var url:String;
      
      protected var text:TextField;
      
      protected var container:MovieClip;
      
      protected var cdkey:String = "";
      
      protected var maxChars:int = 15;
      
      public function ActivityChildView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("max_activity");
         container = mainPanel["container"];
         btns = new Vector.<McButton>();
         this.addChild(mainPanel);
         btnlqlb = new McButton();
         btnlqlb.buttonmc = mainPanel["btn_lqlb"];
         btnlqlb.isButtonModel = true;
         btnlqlb.addEvent();
         btnlqlb.newAddEventListener("event-up",onMouseUp);
         btnlqdhm = new McButton();
         btnlqdhm.buttonmc = mainPanel["btn_lqdhm"];
         btnlqdhm.isButtonModel = true;
         btnlqdhm.addEvent();
         btnlqdhm.newAddEventListener("event-up",onMouseUp);
         text = CreateComponent.createTextField(246,226,240,35,"none",20);
         text.selectable = true;
         text.mouseEnabled = true;
         text.type = "input";
         text.maxChars = maxChars;
         text.restrict = "a-zA-Z0-9";
         mainPanel.addChild(text);
      }
      
      protected function onMouseUp(param1:MoonEvent) : void
      {
         var _loc3_:ActivityVo = null;
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(_loc2_ == btnlqlb)
         {
            if(vo.type == 0)
            {
               if(text.text == "")
               {
                  CreateComponent.createAutoWarnBar("",3,5);
                  return;
               }
               if(text.text.length < maxChars)
               {
                  CreateComponent.createAutoWarnBar("",3,6);
                  return;
               }
            }
            selectUser(1);
         }
         else if(_loc2_ == btnlqdhm)
         {
            Unify.openWebByUrl(vo.url);
         }
         else if(_loc2_.buttonmc.name.indexOf("btn_lqlb_") >= 0)
         {
            if(vo.type == 10)
            {
               if(text.text == "")
               {
                  CreateComponent.createAutoWarnBar("",3,5);
                  return;
               }
               if(text.text.length < maxChars)
               {
                  CreateComponent.createAutoWarnBar("",3,6);
                  return;
               }
            }
            _loc3_ = ItemVoManager.getIns().getActivityById(_loc2_.buttonmc.id);
            vo = new ActivityVo();
            vo.buildFromObject(_loc3_.cloneToObject());
            vo.type = 10;
            selectUser(1);
         }
      }
      
      protected function selectUser(param1:int) : void
      {
         var _loc3_:String = cdkey == "" ? text.text : cdkey;
         var _loc2_:Object = {
            "cdkey":_loc3_,
            "pNum":param1,
            "activeId":vo.id,
            "type":vo.type
         };
         this.newDispatchEvent("ACCEPT_REWARD",_loc2_);
         if(vo.type == 2)
         {
            this.newDispatchEvent("CLOSE_ACTIVITY_CHILD");
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc8_:Array = null;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:McButton = null;
         var _loc5_:int = 0;
         vo = ActivityVo(param1);
         url = vo.picture;
         cdkey = "";
         removeBtns();
         mainPanel.visible = true;
         text.visible = false;
         mainPanel["inputBg"].visible = false;
         mainPanel["btn_lqlb"].visible = false;
         mainPanel["btn_lqdhm"].visible = false;
         mainPanel["btn_lqlb_1"].visible = false;
         mainPanel["btn_lqlb_2"].visible = false;
         mainPanel["btn_lqlb_3"].visible = false;
         mainPanel["btn_lqlb_4"].visible = false;
         mainPanel["btn_lqlb_5"].visible = false;
         mainPanel["btn_lqlb_6"].visible = false;
         if(vo.type == 0)
         {
            startLoadIcon();
            text.text = "";
            text.visible = true;
            mainPanel["inputBg"].visible = true;
            mainPanel["btn_lqlb"].visible = true;
            mainPanel["btn_lqdhm"].visible = true;
            if(vo.url == "-1")
            {
               btnlqdhm.buttonmc.visible = false;
            }
         }
         else if(vo.type == 2)
         {
            selectUser(1);
            mainPanel.visible = false;
         }
         else if(vo.type == 6)
         {
            startLoadIcon();
            mainPanel["btn_lqlb"].visible = true;
         }
         else if(vo.type == 7)
         {
            startLoadIcon();
         }
         else if(vo.type == 10)
         {
            startLoadIcon();
            text.visible = true;
            mainPanel["btn_lqdhm"].visible = true;
            mainPanel["inputBg"].visible = true;
            mainPanel["btn_lqlb_1"].visible = true;
            mainPanel["btn_lqlb_2"].visible = true;
            btnlqlb1 = new McButton();
            btnlqlb1.buttonmc = mainPanel["btn_lqlb_1"];
            btnlqlb1.buttonmc.id = vo.id;
            btnlqlb1.isButtonModel = true;
            btnlqlb1.addEvent();
            btnlqlb1.newAddEventListener("event-up",onMouseUp);
            btnlqlb2 = new McButton();
            btnlqlb2.buttonmc = mainPanel["btn_lqlb_2"];
            btnlqlb2.buttonmc.id = int(vo.childIds[0]);
            btnlqlb2.isButtonModel = true;
            btnlqlb2.addEvent();
            btnlqlb2.newAddEventListener("event-up",onMouseUp);
            btns.push(btnlqlb1,btnlqlb2);
            btnlqlb1.buttonmc.y = btnlqdhm.buttonmc.y;
            btnlqlb2.buttonmc.y = btnlqlb1.buttonmc.y + btnlqlb1.buttonmc.height + 3;
            btnlqlb2.buttonmc.x = btnlqlb1.buttonmc.x;
            if(vo.childIds.length >= 2)
            {
               _loc8_ = [];
               _loc4_ = 229;
               _loc3_ = 322;
               _loc6_ = [].concat(vo.childIds);
               _loc6_.unshift(vo.id);
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc2_ = new McButton();
                  _loc5_ = _loc7_ + 1;
                  _loc2_.buttonmc = mainPanel["btn_lqlb_" + _loc5_];
                  _loc2_.buttonmc.id = int(_loc6_[_loc7_]);
                  _loc2_.isButtonModel = true;
                  _loc2_.buttonmc.visible = true;
                  if(_loc5_ > 2)
                  {
                     _loc2_.addEvent();
                     _loc2_.newAddEventListener("event-up",onMouseUp);
                  }
                  btns.push(_loc2_);
                  _loc8_.push(_loc2_.buttonmc);
                  _loc7_++;
               }
               Unify.displayRank(_loc8_,2,18,14,_loc4_,_loc3_);
            }
         }
         else if(vo.type == 15)
         {
            startLoadIcon();
         }
      }
      
      protected function startLoadIcon() : void
      {
         removeIcon();
         if(PropList.dataActivity[url] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = 529 - icon.width >> 1;
            icon.y = 397 - icon.height >> 1;
            container.addChild(icon);
            AssetManager.getIns().loadAsset(AssetsURL.getActivity(url),"pic",onComplete);
         }
         else
         {
            addIcon();
         }
      }
      
      protected function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         PropList.dataActivity[url] = _loc2_.bitmap;
         addIcon();
      }
      
      protected function removeIcon() : void
      {
         if(icon)
         {
            if(container.contains(icon))
            {
               container.removeChild(icon);
            }
            icon = null;
         }
      }
      
      protected function addIcon() : void
      {
         removeIcon();
         icon = PropList.getCloneActivity(url);
         if(container && icon)
         {
            container.addChild(icon);
         }
      }
      
      private function removeBtns() : void
      {
         if(btns)
         {
            for each(var _loc1_:McButton in btns)
            {
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("event-up",onMouseUp);
               _loc1_ = null;
            }
            btns.length = 0;
         }
      }
      
      override public function dispose() : void
      {
         removeBtns();
         btns = null;
         super.dispose();
      }
   }
}

