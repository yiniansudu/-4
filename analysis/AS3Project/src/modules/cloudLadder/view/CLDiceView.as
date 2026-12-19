package modules.cloudLadder.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.cloudLadder.utils.CloudLadderConst;
   import org.moon.sun.McTabBar;
   
   public class CLDiceView extends BasicView
   {
      
      protected var tabbar:McTabBar;
      
      public function CLDiceView(param1:String)
      {
         var _loc3_:int = 0;
         super();
         this.moduleName = param1;
         this.mainPanel = this.addMovieClip("diceSelect-" + CloudLadderConst.GAME_TYPE);
         var _loc2_:Array = [];
         _loc3_ = 1;
         while(_loc3_ <= 6)
         {
            _loc2_.push("btn" + _loc3_);
            _loc3_++;
         }
         this.tabbar = this.getMcTabBar(_loc2_,mainPanel);
         this.tabbar.tabbarIndex = -1;
         this.getBtn("btn_sure").addEventListener("click",onClick);
         this.getBtn("btn_cancel").addEventListener("click",onClick);
         this.createTitleText(302,235,335,"你确定花费" + CloudLadderProxy.helpVo.assignPointTicket + "点券购买指定步数吗？",0,"center",21,16777215,true);
      }
      
      public function reset() : void
      {
         if(this.tabbar)
         {
            this.tabbar.tabbarIndex = -1;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_sure")
         {
            if(this.tabbar.tabbarIndex < 0)
            {
               this.alert(0,"未选择步数");
               return;
            }
            this.newDispatchEvent("change",this.tabbar.tabbarIndex + 1);
         }
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         this.getBtn("btn_sure").removeEventListener("click",onClick);
         this.getBtn("btn_cancel").removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

