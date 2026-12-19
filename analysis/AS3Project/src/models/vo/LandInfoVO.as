package models.vo
{
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.VoBasic;
   
   public class LandInfoVO extends VoBasic implements IAnimatable
   {
      
      public var info:Array;
      
      public var plantLandNum:int;
      
      public var landDatas:Vector.<LandDataVO>;
      
      private var time:Number;
      
      public var lock:Object;
      
      public function LandInfoVO(param1:int, param2:Array, param3:Number, param4:Object)
      {
         super();
         this.time = param3;
         this.plantLandNum = param1;
         this.info = param2;
         this.lock = param4 || {};
         update();
      }
      
      private function update() : void
      {
         var _loc1_:LandDataVO = null;
         var _loc2_:int = 0;
         landDatas = new Vector.<LandDataVO>();
         _loc2_ = 0;
         while(_loc2_ < this.plantLandNum)
         {
            _loc1_ = null;
            if(info[_loc2_] == null)
            {
               _loc1_ = new LandDataVO({
                  "seedId":-1,
                  "open":true
               });
            }
            else
            {
               info[_loc2_].time = this.time;
               info[_loc2_].open = true;
               _loc1_ = new LandDataVO(info[_loc2_]);
               _loc1_.lockSeedIds = [];
               if(this.lock[_loc2_])
               {
                  _loc1_.lockSeedIds = this.lock[_loc2_];
               }
            }
            _loc1_.id = _loc2_;
            landDatas.push(_loc1_);
            _loc2_++;
         }
         _loc1_;
      }
      
      public function updateByCallBack(param1:Array, param2:Number) : void
      {
         this.time = param2;
         this.info = param1;
         update();
      }
      
      public function updateByLockCallBack(param1:Object) : void
      {
         this.plantLandNum = param1.plantLandNum;
         this.lock = param1.lock || {};
         this.info = param1.landInfo;
         update();
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:LandDataVO = null;
         _loc3_ = 0;
         while(_loc3_ < landDatas.length)
         {
            _loc2_ = landDatas[_loc3_];
            if(_loc2_)
            {
               _loc2_.nextTime -= param1;
               if(_loc2_.nextTime < 0)
               {
                  _loc2_.nextTime = 0;
                  _loc2_.updateState();
               }
            }
            _loc3_++;
         }
      }
   }
}

