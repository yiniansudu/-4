package modules.utils.propskill
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.players.ItemVo;
   import modules.basic.BasicSprite;
   import org.moon.sun.McButton;
   
   public class PropBodySkill extends BasicSprite
   {
      
      private var propBg:MovieClip;
      
      private var _prop:PropSkill;
      
      private var _lock:Bitmap;
      
      private var _learnBtn:McButton;
      
      public var data:Object = {};
      
      public function PropBodySkill(param1:MovieClip)
      {
         super();
         this.propBg = param1;
         this.addChild(param1);
      }
      
      public function addEvent() : void
      {
         this.buttonMode = true;
         this.useHandCursor = true;
         this.addEventListener("click",checkIsDoubleClick);
         this.addEventListener("mouseOver",checkIsDoubleClick);
      }
      
      public function removeEvent() : void
      {
         this.buttonMode = false;
         this.useHandCursor = false;
         this.removeEventListener("click",checkIsDoubleClick);
         this.removeEventListener("mouseOver",checkIsDoubleClick);
      }
      
      private function checkIsDoubleClick(param1:MouseEvent) : void
      {
         if(param1.type == "click")
         {
            this.newDispatchEvent("click");
         }
         else if(param1.type == "mouseOver")
         {
            this.newDispatchEvent("mouseOver");
         }
      }
      
      public function addPropSkill(param1:PropSkill, param2:int = 3, param3:int = 3) : void
      {
         removeProp();
         _prop = param1;
         _prop.x = param2;
         _prop.y = param3;
         this.addChild(_prop);
      }
      
      public function addPropByItemVo(param1:ItemVo, param2:int = 3, param3:int = 3) : void
      {
         removeProp();
         var _loc4_:PropSkill = new PropSkill(param1.id);
         addPropSkill(_loc4_,param2,param3);
      }
      
      public function removeProp() : void
      {
         if(_prop)
         {
            _prop.removeFromParent(true);
            _prop = null;
         }
      }
      
      public function addLock(param1:Bitmap, param2:int = 0, param3:int = 0) : void
      {
         removeLock();
         _lock = param1;
         param1.x = param2;
         param1.y = param3;
         this.addChild(param1);
      }
      
      public function removeLock() : void
      {
         if(_lock)
         {
            this.removeChild(_lock);
            _lock = null;
         }
      }
      
      public function addLearnBtn(param1:MovieClip, param2:int = 0, param3:int = 0) : void
      {
         removeLearnBtn();
         _learnBtn = new McButton();
         _learnBtn.buttonmc = param1;
         _learnBtn.addEvent();
         param1.x = param2;
         param1.y = param3;
         this.addChild(param1);
      }
      
      public function removeLearnBtn() : void
      {
         if(_learnBtn)
         {
            this.removeChild(_learnBtn.buttonmc);
            _learnBtn.dispose();
            _learnBtn = null;
         }
      }
      
      override public function dispose() : void
      {
         removeProp();
         removeLock();
         removeLearnBtn();
         super.dispose();
         data = null;
      }
      
      public function get prop() : PropSkill
      {
         return _prop;
      }
      
      public function get lock() : Bitmap
      {
         return _lock;
      }
      
      public function get learnBtn() : McButton
      {
         return _learnBtn;
      }
   }
}

