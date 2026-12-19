package viewers.component
{
   import com.game.net.AssetManager;
   import com.game.view.component.Component;
   
   public class ViewerBasic extends Component
   {
      
      protected var _ass:AssetManager = AssetManager.getIns();
      
      public function ViewerBasic()
      {
         super();
      }
   }
}

