package modules.batch.view
{
   import models.vo.players.ItemVo;
   
   public class BUseView extends ABasicBatchView
   {
      
      public function BUseView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.setView("usePanel");
         propMessage = this.createPropBodyMessage(446,257,1);
      }
      
      override protected function setPropMessage() : void
      {
         this.removePropBodyAll(this.propMessage);
         this.propMessage.propBodys[0].addPropByItemVo(new ItemVo(propVo.id,totalPage));
         this.addPropBodyEvent(this.propMessage);
      }
   }
}

