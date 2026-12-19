package modules.doubleNinthDay.view
{
   import flash.text.TextField;
   import models.vo.module.ChongYangHelpVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.doubleNinthDay.model.DNDProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   
   public class DNDBuffView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var vo:ChongYangHelpVo;
      
      public function DNDBuffView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("buffPanel");
         super.render();
         propMessage = this.createPropBodyMessage(477,172);
         vo = DNDProxy.helpVo;
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(vo.itemId,vo.num));
         this.addPropBodyEvent(propMessage);
         this.update();
      }
      
      public function update() : void
      {
         var _loc1_:Object = Unify.getFmAndFzById(vo.itemId,vo.num);
         propMessage.propBodys[0].addFenShu(_loc1_.show,_loc1_.color);
      }
      
      public function get itemId() : int
      {
         return vo.itemId;
      }
   }
}

