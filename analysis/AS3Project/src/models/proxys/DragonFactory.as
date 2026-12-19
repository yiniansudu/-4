package models.proxys
{
   import dragonBones.factories.NativeFactory;
   import flash.events.Event;
   import models.vo.DragonRes;
   
   public class DragonFactory extends NativeFactory
   {
      
      public var isComplete:Boolean;
      
      private var cb:Function;
      
      private var _cbs:Array = [];
      
      private var _waitcb:Array = [];
      
      private var _deleted:Boolean;
      
      public function DragonFactory(param1:Function)
      {
         super();
         this.cb = param1;
         this.addEventListener("complete",onFacComplete);
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      protected function onFacComplete(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:* = undefined;
         this.isComplete = true;
         this.cb && this.cb();
         _loc3_ = 0;
         while(_loc3_ < _cbs.length)
         {
            _loc2_ = _cbs[_loc3_];
            _loc2_ && _loc2_();
            _loc3_++;
         }
      }
      
      public function addCb(param1:Function) : void
      {
         this._cbs.push(param1);
      }
      
      public function build13(param1:String, param2:Function = null) : void
      {
         var url:String = param1;
         var cb:Function = param2;
         var self:DragonFactory = this;
         new DragonRes(this,url,function():void
         {
            var _loc1_:* = undefined;

            self.isComplete = true;
            cb && cb();
            while(_waitcb.length > 0)
            {
               _loc1_ = _waitcb.shift();
               _loc1_ && _loc1_();
            }
         });
      }
      
      override public function dispose(param1:Boolean = true) : void
      {
         this._deleted = true;
         super.dispose(param1);
      }
      
      public function wait(param1:Function) : void
      {
         if(this.isComplete)
         {
            param1 && param1();
         }
         else
         {
            this._waitcb.push(param1);
         }
      }
   }
}

