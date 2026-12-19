package modules.oldPlayer.view
{
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class OPGiftView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      public function OPGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("gift_panel");
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         this.hide("ylqIcon");
         this.hide("btn_get");
         var _loc2_:Object = Unify.currPlayer.oldPlayerReturn;
         var _loc1_:Number = Number(_loc2_.buffGetTime);
         var _loc3_:Number = GameData.time;
         if(DateModelManager.getIns().onTheSameDay(_loc1_,_loc3_))
         {
            this.show("ylqIcon");
         }
         else
         {
            this.show("btn_get");
         }
      }
   }
}

