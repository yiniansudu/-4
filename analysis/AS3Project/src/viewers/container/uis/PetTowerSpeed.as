package viewers.container.uis
{
   import com.game.net.AssetManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import models.GameData;
   import modules.systemset.model.SystemVo;
   
   public class PetTowerSpeed
   {
      
      private var spees:Array;
      
      private var btns:Array;
      
      private var currBtns:Array;
      
      private var currBtn:PetTowerSpeedButton;
      
      private var addNum:int;
      
      public function PetTowerSpeed(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:Array)
      {
         var _loc11_:int = 0;
         var _loc6_:Number = NaN;
         var _loc9_:String = null;
         var _loc8_:String = null;
         var _loc10_:MovieClip = null;
         var _loc7_:MovieClip = null;
         var _loc5_:PetTowerSpeedButton = null;
         super();
         this.spees = param4;
         this.btns = [];
         this.addNum = 0;
         _loc11_ = 0;
         while(_loc11_ < param4.length)
         {
            _loc6_ = Number(param4[_loc11_]);
            _loc9_ = "btn_ptjs" + _loc6_ + "_1";
            _loc8_ = "btn_ptjs" + _loc6_ + "_2";
            _loc10_ = getPetPkMc(_loc9_);
            _loc7_ = getPetPkMc(_loc8_);
            _loc5_ = new PetTowerSpeedButton(param1,param2,param3,_loc10_,_loc7_,_loc6_ - 1);
            _loc5_.visible = false;
            _loc5_.addEventListener("speedup_open",this.onspeedup_open);
            _loc5_.addEventListener("speedup_close",this.onspeedup_close);
            this.btns.push(_loc5_);
            _loc11_++;
         }
         currBtns = btns.concat();
         this.show();
         setTimeout(this.onAddToStage,100);
      }
      
      protected function onAddToStage() : void
      {
         var _loc1_:int = this.getSpeed();
         var _loc2_:int = 0;
         while(_loc2_ < this.spees.length)
         {
            if(this.btns[_loc2_].speed <= _loc1_)
            {
               this.btns[_loc2_].Click();
            }
            _loc2_++;
         }
      }
      
      private function saveSpeed(param1:int) : void
      {
         var _loc2_:SystemVo = GameData.systemData.readSo();
         if(_loc2_)
         {
            if(_loc2_.saveData["PetTowerSpeed"] == null)
            {
            }
            _loc2_.saveData["PetTowerSpeed"] = param1;
            GameData.systemData.writeSo(_loc2_);
         }
      }
      
      private function getSpeed() : int
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         if(!_loc1_)
         {
            return 0;
         }
         return _loc1_.saveData["PetTowerSpeed"] || 0;
      }
      
      protected function onspeedup_close(param1:Event) : void
      {
         currBtns.length = 0;
         currBtns = btns.concat();
         this.show();
         this.saveSpeed(0);
      }
      
      protected function onspeedup_open(param1:Event) : void
      {
         this.saveSpeed(currBtn.speed);
         this.show();
      }
      
      private function show() : void
      {
         var _loc1_:PetTowerSpeedButton = null;
         if(currBtns.length > 0)
         {
            if(currBtn)
            {
               currBtn.hide();
               currBtn.visible = false;
            }
            _loc1_ = currBtns.shift();
            _loc1_.visible = true;
            currBtn = _loc1_;
         }
      }
      
      private function getPetPkMc(param1:String) : MovieClip
      {
         var _loc2_:* = null;
         var _loc3_:Class = AssetManager.getIns().getClass("petPkUI",param1);
         return new _loc3_();
      }
   }
}

