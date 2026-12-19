package modules.moreManBattle.view
{
   import modules.basic.BasicView;
   
   public class RoomView extends BasicView
   {
      
      public function RoomView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "moreManBattle";
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
   }
}

