package modules.mazeTwo.view
{
   import com.peachpit.aas3wdp.commands.ICommand;
   import com.peachpit.aas3wdp.commands.IRedoableCommand;
   import com.peachpit.aas3wdp.commands.IUndoableCommand;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Timer;
   import models.configs.CommonConfig;
   import models.vo.module.GridVo;
   import modules.basic.BasicView;
   import modules.mazeTwo.commands.CommandManager;
   import modules.mazeTwo.commands.PositionCommand;
   import modules.mazeTwo.model.MazeTwoModelManager;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   
   public class WalkGrid extends BasicView
   {
      
      private var status:int = 0;
      
      private const RUN_STOP:int = 0;
      
      private const RUN_START:int = 1;
      
      private const RUN_LADDER:int = 2;
      
      private var innerStage:Object;
      
      private var cwidth:int = 492;
      
      private var cheight:int = 350;
      
      private var mapWidth:int = 492;
      
      private var mapHeight:int = 490;
      
      private var grid:MovieClip;
      
      private var role:MovieClip;
      
      private var isForward:Boolean = true;
      
      private var index:int = 0;
      
      private var recordIndex:int = 0;
      
      private var gridIndex:int = 0;
      
      private var numIndex:int = 0;
      
      private var grids:Array = [];
      
      private var gridManager:CommandManager;
      
      private var ladderManager:CommandManager;
      
      private var timer:Timer;
      
      public function WalkGrid()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mazeTwo";
         role = getMovieClip("role");
         role.gotoAndStop(Unify.getP1Frame());
         gridManager = new CommandManager();
         ladderManager = new CommandManager();
         initStage();
         createGrid();
         timer = new Timer(25);
         timer.addEventListener("timer",onLoop);
         timer.start();
      }
      
      private function initStage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 54;
         innerStage = {
            "left":_loc2_,
            "top":_loc1_,
            "right":cwidth - _loc2_,
            "bottom":cheight - _loc1_
         };
      }
      
      private function createGrid() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = new Array("mc1","mc2","mc3","mc3");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = getMovieClip(_loc2_[_loc3_]);
            grids.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function initGrid() : void
      {
         var _loc10_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc7_:String = null;
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         var _loc9_:String = null;
         var _loc3_:IconLoad = null;
         if(grid)
         {
            this.removeChild(grid);
            grid = null;
         }
         grid = grids[gridIndex];
         this.addChild(grid);
         grid.addChild(role);
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < grid.numChildren)
         {
            _loc5_ = grid.getChildByName("g" + _loc10_) as MovieClip;
            if(_loc5_)
            {
               _loc7_ = _loc5_.name;
               _loc6_ = _loc7_.split("g");
               _loc8_ = int(_loc6_[1]);
               if(_loc8_ == numIndex)
               {
                  role.x = _loc5_.x;
                  role.y = _loc5_.y;
               }
               _loc1_ = int("" + (int(gridIndex + 1)) + _loc8_);
               _loc9_ = MazeTwoModelManager.getIns().getGridVoById(_loc1_).icon;
               if(_loc9_ != "-1")
               {
                  _loc3_ = new IconLoad();
                  _loc3_.type = "grid";
                  _loc3_.load(_loc9_,8,2);
                  _loc5_.addChild(_loc3_);
               }
               _loc2_.push(_loc5_);
            }
            _loc5_ = grid.getChildByName("l" + _loc10_) as MovieClip;
            if(_loc5_)
            {
               _loc5_.visible = false;
               _loc4_.push(_loc5_);
            }
            _loc10_++;
         }
         pushCommand(gridManager,_loc2_);
         pushCommand(ladderManager,_loc4_);
         gridManager.setPosition(numIndex);
         moveEvery();
      }
      
      private function pushCommand(param1:CommandManager, param2:Array) : void
      {
         var _loc8_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc5_:ICommand = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:MovieClip = null;
         param1.setPosition(0);
         _loc8_ = 0;
         while(_loc8_ < param2.length - 1)
         {
            _loc3_ = param2[_loc8_];
            _loc5_ = new PositionCommand(role);
            if(_loc8_ < param2.length)
            {
               _loc4_ = param2[_loc8_ + 1];
               _loc7_ = _loc4_.x;
               _loc6_ = _loc4_.y;
            }
            else
            {
               _loc7_ = _loc3_.x;
               _loc6_ = _loc3_.y;
            }
            PositionCommand(_loc5_).setPosition(new Point(_loc3_.x,_loc3_.y),new Point(_loc7_,_loc6_));
            param1.putCommand(_loc5_);
            _loc8_++;
         }
      }
      
      private function nextLevel() : void
      {
         if(gridIndex == 3)
         {
            gridIndex = 0;
         }
         else
         {
            gridIndex = gridIndex + 1;
         }
         this.x = this.y = 0;
         numIndex = 0;
         status = 0;
         isForward = true;
         initGrid();
         sendMessage();
      }
      
      private function get gridId() : int
      {
         if(gridManager.getPosition() < 0)
         {
            gridManager.setPosition(0);
         }
         var _loc2_:int = gridManager.getPosition();
         var _loc1_:String = int(gridIndex + 1) + "" + _loc2_;
         return int(_loc1_);
      }
      
      private function sendMessage() : void
      {
         this.newDispatchEvent("scene.holidayHandler.goGrid",{
            "id":gridId,
            "gridOrder":CommonConfig.gridOrder
         });
      }
      
      public function set step(param1:int) : void
      {
         index = param1;
         status = 1;
         isForward = true;
      }
      
      public function get isStop() : Boolean
      {
         return status == 0;
      }
      
      public function initMap(param1:int) : void
      {
         if(param1 != 0)
         {
            gridIndex = int(String(param1).substr(0,1)) - 1;
            numIndex = int(String(param1).substr(1));
         }
         initGrid();
      }
      
      public function goGrid(param1:int) : void
      {
         trace("摇到:" + param1);
         index = Math.abs(param1);
         if(param1 > 0)
         {
            isForward = true;
         }
         else
         {
            isForward = false;
            gridManager.setPosition(gridManager.getPosition() - 1);
         }
         status = 1;
      }
      
      private function moveEvery() : void
      {
         var _loc1_:int = role.x + this.x;
         var _loc2_:int = role.y + this.y;
         if(_loc1_ < innerStage.left)
         {
            this.x = innerStage.left - role.x;
            if(this.x > 0)
            {
               this.x = 0;
            }
         }
         else if(_loc1_ > innerStage.right)
         {
            this.x = innerStage.right - role.x;
            if(this.x <= mapWidth - grid.width)
            {
               this.x = mapWidth - grid.width;
            }
         }
         if(_loc2_ < innerStage.top)
         {
            this.y = innerStage.top - role.y;
            if(this.y > 0)
            {
               this.y = 0;
            }
         }
         else if(_loc2_ > innerStage.bottom)
         {
            this.y = innerStage.bottom - role.y;
            if(this.y <= mapHeight - grid.height)
            {
               this.y = mapHeight - grid.height;
            }
         }
      }
      
      private function checkLadder() : void
      {
         var _loc1_:GridVo = MazeTwoModelManager.getIns().getGridVoById(gridId);
         if(_loc1_.isJump != 0)
         {
            if(_loc1_.isJump == 1 && isForward == true)
            {
               recordIndex = index - 1;
               status = 2;
               PositionCommand(gridManager.current()).setReceiverPosition();
               ladderManager.setPosition(0);
               index = ladderManager.commandMaxNum;
            }
            else if(_loc1_.isJump == 2 && isForward == false)
            {
               recordIndex = index - 1;
               status = 2;
               PositionCommand(gridManager.current()).setReceiverNextPosition();
               ladderManager.setPosition(ladderManager.commandMaxNum - 1);
               index = ladderManager.commandMaxNum;
            }
         }
      }
      
      protected function moveLadder() : void
      {
         if(ladderManager.getPosition() > 0 && ladderManager.getPosition() < ladderManager.commandMaxNum - 1)
         {
            grid.door.x = role.x;
            grid.door.y = role.y;
         }
      }
      
      private function returnWalk() : void
      {
         if(index == 0)
         {
            if(recordIndex != 0)
            {
               index = recordIndex;
               status = 1;
            }
            if(isForward)
            {
               gridManager.next();
               PositionCommand(gridManager.current()).setReceiverPosition();
            }
            else
            {
               gridManager.previous();
               PositionCommand(gridManager.current()).setReceiverNextPosition();
            }
         }
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc2_:ICommand = null;
         if(status == 0)
         {
            return;
         }
         if(index == 0)
         {
            status = 0;
            sendMessage();
            if(gridManager.hasNextCommands() == false)
            {
               nextLevel();
            }
         }
         if(status == 1)
         {
            if(isForward)
            {
               if(gridManager.hasNextCommands())
               {
                  _loc2_ = gridManager.current();
                  if(_loc2_ is IRedoableCommand)
                  {
                     IRedoableCommand(_loc2_).redo();
                     if(PositionCommand(_loc2_).distanceIsZero())
                     {
                        gridManager.next();
                        index = index - 1;
                     }
                  }
               }
               else
               {
                  sendMessage();
                  nextLevel();
               }
            }
            else if(gridManager.hasPreviousCommands())
            {
               _loc2_ = gridManager.current();
               if(_loc2_ is IUndoableCommand)
               {
                  IUndoableCommand(_loc2_).undo();
                  if(PositionCommand(_loc2_).distanceIsZero())
                  {
                     index = index - 1;
                     if(index != 0)
                     {
                        gridManager.previous();
                     }
                  }
               }
            }
            else
            {
               checkInStart();
            }
            if(index != 0)
            {
               checkLadder();
            }
         }
         else if(status == 2)
         {
            if(isForward)
            {
               if(ladderManager.hasNextCommands())
               {
                  _loc2_ = ladderManager.current();
                  if(_loc2_ is IRedoableCommand)
                  {
                     IRedoableCommand(_loc2_).redo();
                     if(PositionCommand(_loc2_).distanceIsZero())
                     {
                        ladderManager.next();
                        index = index - 1;
                        returnWalk();
                     }
                     moveLadder();
                  }
               }
            }
            else if(ladderManager.hasPreviousCommands())
            {
               _loc2_ = ladderManager.current();
               if(_loc2_ is IUndoableCommand)
               {
                  IUndoableCommand(_loc2_).undo();
                  if(PositionCommand(_loc2_).distanceIsZero())
                  {
                     ladderManager.previous();
                     index = index - 1;
                     returnWalk();
                  }
                  moveLadder();
               }
            }
         }
         moveEvery();
      }
      
      private function checkInStart() : void
      {
         if(gridManager.getPosition() == 0 || gridManager.getPosition() == -1)
         {
            status = 0;
            ladderManager.setPosition(0);
            this.newDispatchEvent("onStart");
         }
      }
      
      override public function dispose() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onLoop);
            timer = null;
         }
         super.dispose();
      }
   }
}

