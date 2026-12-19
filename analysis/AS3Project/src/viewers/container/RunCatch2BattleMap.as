package viewers.container
{
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Shape;
   import utils.CBTypes;
   import utils.Physics;
   
   public class RunCatch2BattleMap extends RunCatchBattleMap
   {
      
      private var ground123Arr:Vector.<Body> = new Vector.<Body>();
      
      private var ground123xy:Vec2;
      
      private var ground456Arr:Vector.<Body> = new Vector.<Body>();
      
      private var ground4xy:Vec2;
      
      private var _preRands:Array;
      
      private var _bgBDs:Vector.<BitmapData>;
      
      private var devLocal__bitmap2:Bitmap;
      
      public function RunCatch2BattleMap()
      {
         super();
      }
      
      override protected function createUI() : void
      {
         var _loc8_:int = 0;
         var _loc6_:Body = null;
         var _loc4_:int = 0;
         var _loc2_:Body = null;
         var _loc5_:int = 0;
         var _loc1_:Class = null;
         var _loc7_:BitmapData = null;
         super.createUI();
         if(_run_tip1)
         {
            _run_tip1.mc.mx.visible = false;
            _run_tip1.mc.mc.visible = true;
         }
         _preRands = [];
         _loc8_ = 0;
         while(_loc8_ < 2)
         {
            _loc6_ = createGround("ground123",347);
            ground123Arr.push(_loc6_);
            if(!ground123xy)
            {
               ground123xy = _loc6_.position.copy();
            }
            _loc6_.position.x = _loc8_;
            _loc6_.position.y = 1000;
            _loc8_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = createGround("ground456",520);
            ground456Arr.push(_loc2_);
            if(!ground4xy)
            {
               ground4xy = _loc2_.position.copy();
            }
            _loc2_.position.x = _loc4_;
            _loc2_.position.y = 1000;
            _loc4_++;
         }
         _bgBDs = new Vector.<BitmapData>();
         var _loc3_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc1_ = _ass.getClass(_loc3_,"bg" + (_loc5_ + 1));
            _loc7_ = new _loc1_();
            _bgBDs.push(_loc7_);
            _loc5_++;
         }
      }
      
      override protected function getExitPos() : Point
      {
         return new Point(_boss.position.x + 300,_boss.position.y - 160);
      }
      
      private function createGround(param1:String, param2:int) : Body
      {
         var _loc8_:int = 0;
         var _loc7_:Shape = null;
         var _loc9_:String = AssetsURL.getMapURL(_levInfo.mapURL + ".swf");
         var _loc4_:Class = _ass.getClass(_loc9_,param1);
         var _loc5_:MovieClip = new _loc4_();
         var _loc10_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         _loc10_.draw(_loc5_);
         var _loc6_:Body = Physics.Ins.createFromBD(_loc10_,0,param2);
         _loc6_.type = BodyType.KINEMATIC;
         _loc6_.cbTypes.add(CBTypes.groundType);
         var _loc3_:BodyUserData = new BodyUserData();
         _loc3_.group = "ground";
         _loc6_.userData.data = _loc3_;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.shapes.length)
         {
            _loc7_ = _loc6_.shapes.at(_loc8_);
            _loc7_.filter.collisionGroup = 2048;
            _loc8_++;
         }
         return _loc6_;
      }
      
      override protected function createBG() : void
      {
         var _loc1_:Bitmap = null;
         var _loc6_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc4_:Point = null;
         if(!_bitmap1)
         {
            _loc1_ = TMXLayer(_bgContainer.bg3.getChildAt(0)).getChildAt(0) as Bitmap;
            _bitmap1 = _loc1_;
            devLocal__bitmap2 = new Bitmap(_loc1_.bitmapData);
            devLocal__bitmap2.x = _loc1_.x + _loc1_.width;
            _loc1_.parent.addChild(devLocal__bitmap2);
         }
         var _loc3_:Point = _bitmap1.localToGlobal(new Point());
         var _loc2_:Point = devLocal__bitmap2.localToGlobal(new Point());
         if(_loc3_.x < -_bitmap1.width)
         {
            _bitmap1.x = devLocal__bitmap2.x + devLocal__bitmap2.width;
         }
         if(_loc2_.x < -devLocal__bitmap2.width)
         {
            devLocal__bitmap2.x = _bitmap1.x + _bitmap1.width;
         }
         _loc5_ = 0;
         while(_loc5_ < _bgContainer.bg1.numChildren)
         {
            _loc6_ = _bgContainer.bg1.getChildAt(_loc5_);
            _loc4_ = _loc6_.localToGlobal(new Point());
            if(_loc4_.x < -_loc6_.width)
            {
               _bgContainer.bg1.removeChildAt(_loc5_);
               break;
            }
            _loc5_++;
         }
      }
      
      override protected function createRand() : int
      {
         return int(BattleModelManager.getIns().getRandom() * 6 + 1);
      }
      
      override protected function onRand(param1:int) : int
      {
         var _loc2_:Bitmap = null;
         var _loc4_:Body = null;
         var _loc3_:Body = null;
         if(_preRands.length == 0)
         {
            if(param1 < 4)
            {
               _preRands.push(1,2);
            }
            if(param1 < 4)
            {
               _loc4_ = getGround123();
               _loc4_.position.setxy(_ww - 1200 + ground123xy.x,ground123xy.y);
               _loc2_ = new Bitmap(_bgBDs[0]);
               _loc2_.x = _ww - 1200;
               _bgContainer.bg1.addChild(_loc2_);
               param1 = 1;
            }
            else
            {
               _loc3_ = getGround4();
               _loc3_.position.setxy(_ww - 1200 + ground4xy.x,ground4xy.y);
               _loc2_ = new Bitmap(_bgBDs[1]);
               _bgContainer.bg1.addChild(_loc2_);
               _loc2_.x = _ww - 1200;
            }
         }
         else
         {
            _preRands.shift();
            if(_preRands.length == 1)
            {
               param1 = 2;
            }
            else if(_preRands.length == 0)
            {
               param1 = 3;
            }
         }
         return param1;
      }
      
      private function getGround123() : Body
      {
         ground123Arr.sort(cccc);
         return ground123Arr[0];
      }
      
      private function getGround4() : Body
      {
         ground456Arr.sort(cccc);
         return ground456Arr[0];
      }
      
      private function cccc(param1:Body, param2:Body) : *
      {
         if(param1.position.x < param2.position.x)
         {
            return -1;
         }
         if(param1.position.x > param2.position.x)
         {
            return 1;
         }
         return 0;
      }
      
      override protected function createTip3() : void
      {
         if(_runTip3)
         {
            return;
         }
         super.createTip3();
         if(_runTip3)
         {
            _runTip3.mc.visible = true;
            _runTip3.mx.visible = false;
         }
      }
   }
}

