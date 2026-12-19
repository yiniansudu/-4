package modules.pet.view
{
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   
   public class RenameView extends BasicView
   {
      
      private var propMessage:PropMessage;
      
      private var txtName:TextField;
      
      private var itemId:int;
      
      private var type:int;
      
      public function RenameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("renamePanel");
         super.render();
         txtName = TextManager.createInputTextField(343,221,263,28,"none",20,16777215);
         txtName.maxChars = 4;
         mainPanel.addChild(txtName);
         itemId = moduleName == "pet" ? 105300017 : 105300018;
         type = moduleName == "pet" ? 0 : 1;
         propMessage = this.createPropBodyMessage(446,307);
      }
      
      public function update() : void
      {
         this.removePropBodyAll(propMessage);
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.addPropByItemVo(new ItemVo(itemId,0));
         var _loc2_:Object = Unify.getFmAndFzById(itemId);
         _loc1_.addFenShu(_loc2_.show,_loc2_.color);
         this.addPropBodyEvent(propMessage);
         txtName.text = "";
      }
      
      public function get newName() : String
      {
         return Unify.trim(txtName.text);
      }
      
      public function get param() : Object
      {
         return {
            "name":newName,
            "type":type
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

