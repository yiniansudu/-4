package modules.groupForum
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.GroupVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   
   public class GroupForumModule extends ModuleBasic
   {
      
      private var scrollBar:ScrollBar;
      
      private var container:MovieClip;
      
      private var itemHeight:int = 0;
      
      public function GroupForumModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "groupForum";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         container = mainContent.container;
         addBtnEvent();
         addContainer();
         scrollBar = CreateComponent.createScroll(container,787,114,638,357);
         this.addChild(scrollBar);
      }
      
      override protected function init() : void
      {
         container.y = 0;
      }
      
      private function addBtnEvent() : void
      {
         getBtn("btn_jrqz").addEventListener("click",onClick);
         getBtn("btn_wyft").addEventListener("click",onClick);
      }
      
      private function addContainer() : void
      {
         var _loc7_:int = 0;
         var _loc6_:GroupVo = null;
         var _loc5_:Vector.<GroupVo> = ItemVoManager.getIns().groupVos;
         var _loc2_:Vector.<GroupVo> = new Vector.<GroupVo>();
         var _loc1_:int = 100;
         var _loc4_:int = 100;
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            if(_loc6_.id == _loc1_)
            {
               _loc2_.push(_loc6_);
               _loc1_++;
               if(_loc7_ == _loc5_.length - 1)
               {
                  if(_loc2_.length > 0)
                  {
                     addTxtItem(_loc2_,_loc3_);
                     return;
                  }
               }
            }
            else
            {
               if(_loc2_.length > 0)
               {
                  addTxtItem(_loc2_,_loc3_);
                  _loc2_.length = 0;
                  _loc3_++;
               }
               _loc1_ = _loc4_ += 100;
               _loc7_--;
            }
            _loc7_++;
         }
      }
      
      private function addTxtItem(param1:Vector.<GroupVo>, param2:*) : void
      {
         var _loc3_:TxtItem = new TxtItem(param1);
         _loc3_.y = itemHeight;
         container.addChild(_loc3_);
         itemHeight += _loc3_.height;
         trace(container.x);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_jrqz")
         {
            Unify.openWebByUrl("https://my.4399.com/forums-mtag-tagid-82186.html");
         }
         else
         {
            Unify.openWebByUrl("https://my.4399.com/forums/thread-send-tagid-82186");
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         getBtn("btn_jrqz").removeEventListener("click",onClick);
         getBtn("btn_wyft").removeEventListener("click",onClick);
         super.destroy();
      }
   }
}

import flash.events.TextEvent;
import flash.text.TextField;
import models.vo.module.GroupVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.Unify;

class TxtItem extends BasicView
{
   
   private var vos:Vector.<GroupVo>;
   
   public function TxtItem(param1:Vector.<GroupVo>)
   {
      super();
      this.vos = param1;
      initView();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "groupForum";
      mainPanel = getMovieClip("titleBg");
      this.addChild(mainPanel);
   }
   
   protected function initView() : void
   {
      var _loc4_:int = 0;
      var _loc2_:TextField = null;
      var _loc3_:GroupVo = null;
      var _loc1_:String = null;
      _loc4_ = 0;
      while(_loc4_ < vos.length)
      {
         _loc3_ = vos[_loc4_];
         if(_loc4_ == 0)
         {
            _loc2_ = CreateComponent.createTextField(10,1,150,27,"left",20,16737792);
            _loc2_.text = _loc3_.content;
         }
         else
         {
            _loc2_ = CreateComponent.createTextField(0,34 + 30 * (_loc4_ - 1),150,27,"left",18,0,false);
            _loc2_.mouseEnabled = true;
            _loc1_ = "<font color=\'#000000\'>" + _loc3_.content + "</font>";
            _loc1_ = _loc1_ + "<font color=\'#CC6600\'><u><a href=\'event:" + _loc3_.url + "\' target=\'_blank\'>查看>></a></u></font>";
            _loc2_.htmlText = _loc1_;
            _loc2_.addEventListener("link",clickLink);
         }
         this.addChild(_loc2_);
         _loc4_++;
      }
   }
   
   private function clickLink(param1:TextEvent) : void
   {
      Unify.openWebByUrl(param1.text);
   }
}
