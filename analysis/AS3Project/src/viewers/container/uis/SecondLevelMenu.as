package viewers.container.uis
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.utils.Scale9Image;
   
   public class SecondLevelMenu extends BasicView
   {
      
      private var bg:Scale9Image;
      
      private var container:Sprite;
      
      private var items:Array = [];
      
      private var host:DisplayObject;
      
      private var itemCon:Sprite;
      
      private var arrow:MovieClip;
      
      private var clearTime:Number;
      
      public function SecondLevelMenu(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         container = new Sprite();
         itemCon = new Sprite();
         bg = new Scale9Image(this.getBitmap("btnContainer"),"auto",true,new Rectangle(15,20,96,71));
         arrow = this.getMovieClip("bg2Arrow");
         container.addChild(arrow);
         container.addChild(bg);
         container.addChild(itemCon);
         bg.y = 10;
      }
      
      public function devMenuInit() : void
      {
         items.length = 0;
      }
      
      public function push(param1:SimpleButton) : void
      {
         if(items.indexOf(param1) == -1)
         {
            items.push(param1);
         }
      }
      
      public function resetButtonPos() : void
      {
         var _loc1_:Array = [];
         itemCon.removeChildren();
         for each(var _loc2_:DisplayObject in items)
         {
            if(_loc2_ && _loc2_.visible)
            {
               _loc2_.visible = true;
               itemCon.addChild(_loc2_);
               _loc1_.push(_loc2_);
            }
         }
         if(_loc1_.length > 0)
         {
            Unify.displayRank(_loc1_,4,1,1,10,15);
            bg.width = itemCon.width + 20;
            bg.height = itemCon.height + 20;
            arrow.x = bg.width >> 1;
         }
      }
      
      public function openStarBox(param1:DisplayObject) : void
      {
         resetButtonPos();
         host = param1;
         var _loc2_:Point = param1.parent.localToGlobal(new Point(param1.x,param1.y));
         container.x = _loc2_.x + (param1.width - container.width) / 2;
         container.y = _loc2_.y + param1.height;
         this.addCover();
         this.addChild(container);
         this.stage.removeEventListener("mouseMove",onMoveHandler);
         this.stage.addEventListener("mouseMove",onMoveHandler);
         clearTimeout(clearTime);
         this.x = 0;
      }
      
      protected function onMoveHandler(param1:MouseEvent) : void
      {
         var _loc2_:Rectangle = host.getBounds(null);
         if(!_loc2_.containsPoint(new Point(host.mouseX,host.mouseY)))
         {
            _loc2_ = container.getBounds(null);
            if(!_loc2_.containsPoint(new Point(container.mouseX,container.mouseY)))
            {
               this.close();
            }
         }
      }
      
      public function get buttons() : Array
      {
         return items;
      }
      
      public function close() : void
      {
         this.x = 1500;
         clearTimeout(clearTime);
         clearTime = setTimeout(delayClose,500);
      }
      
      private function delayClose() : void
      {
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onMoveHandler);
         }
         this.removeFromParent();
         this.removeCover();
      }
   }
}

