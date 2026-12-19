package
{
   import com.game.net.AssetManager;
   import com.hurlant.math.BigInteger;
   import flash.display.Sprite;
   import flash.events.Event;
   import modules.utils.CreateComponent;
   import viewers.container.layers.TopLayer;
   import viewers.container.layers.UILayer;
   
   public class Main extends Sprite
   {
      
      private var _ass:AssetManager;
      
      private var _gameLayer:Sprite;
      
      private var _uiLayer:UILayer;
      
      private var _topLayer:TopLayer;
      
      public function Main()
      {
         super();
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener("addedToStage",init);
         }
         BigInteger;
      }
      
      private function init(param1:Event = null) : void
      {
         removeEventListener("addedToStage",init);
         this.graphics.beginFill(0);
         this.graphics.drawRect(0,0,100,100);
         this.graphics.endFill();
      }
      
      public function createLayerGame() : Sprite
      {
         _gameLayer = new Sprite();
         addChild(_gameLayer);
         return _gameLayer;
      }
      
      public function createLayerUI() : UILayer
      {
         _uiLayer = new UILayer();
         addChild(_uiLayer);
         return _uiLayer;
      }
      
      public function createLayerTop() : TopLayer
      {
         _topLayer = new TopLayer();
         addChild(_topLayer);
         addChild(CreateComponent.moduleTopLayer);
         return _topLayer;
      }
      
      public function createGameMenu() : void
      {
         _ass = AssetManager.getIns();
      }
   }
}

