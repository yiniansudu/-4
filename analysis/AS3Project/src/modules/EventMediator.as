package modules
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EventMediator extends Mediator
   {
      
      protected var basicView:BasicView;
      
      protected var container:Sprite;
      
      public function EventMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2);
         basicView = param2 as BasicView;
         basicView.setModuleName(param3);
         basicView.renderComplete = renderComplete;
      }
      
      protected function initView() : void
      {
      }
      
      protected function initViewBack(param1:Object) : void
      {
      }
      
      protected function renderComplete() : void
      {
         addSimpleteButtonEvent();
      }
      
      protected function addSimpleteButtonEvent() : void
      {
         var _loc2_:int = 0;
         removeSimpleteButtonEvent();
         var _loc1_:Vector.<SimpleButton> = basicView.simpleteButtons;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc1_[_loc2_].addEventListener("click",onBtnClick);
            _loc2_++;
         }
      }
      
      protected function removeSimpleteButtonEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Vector.<SimpleButton> = basicView.simpleteButtons;
         if(_loc1_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].removeEventListener("click",onBtnClick);
               _loc2_++;
            }
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         buttonHandler(_loc2_.name);
      }
      
      protected function buttonHandler(param1:String) : void
      {
         trace(param1,"只出现名字不起作用，查看viewComponent是否传错了，特别是在view中");
      }
      
      override public function onRemove() : void
      {
         removeSimpleteButtonEvent();
         if(basicView)
         {
            basicView.removeFromParent(true);
            basicView = null;
         }
         super.onRemove();
      }
   }
}

