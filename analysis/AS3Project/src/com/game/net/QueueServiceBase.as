package com.game.net
{
   import com.game.net.interfaceClass.IQueue;
   import com.game.net.interfaceClass.IQueueVO;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class QueueServiceBase extends EventDispatcher implements IQueue
   {
      
      protected var _list:Dictionary;
      
      protected var _queueList:Vector.<IQueueVO>;
      
      private var _errorList:Array;
      
      protected var _isLoading:Boolean = false;
      
      public var needCheckCache:Boolean = true;
      
      public var isAuto:Boolean = true;
      
      protected var _total:int = 0;
      
      public function QueueServiceBase()
      {
         super();
         this._list = new Dictionary();
         this._queueList = new Vector.<IQueueVO>();
         this._errorList = [];
      }
      
      public function add(param1:IQueueVO) : void
      {
         this._queueList.push(param1);
         if(this.isAuto == false)
         {
            return;
         }
         var _loc3_:int = int(_total + 1);
         _total = _loc3_;
         this._start();
      }
      
      public function remove(param1:IQueueVO) : void
      {
         for each(var _loc2_ in _list)
         {
            if(_loc2_.url == param1.url)
            {
               _loc2_ = null;
               break;
            }
         }
      }
      
      public function start() : void
      {
         this._start();
      }
      
      private function _start() : void
      {
         var _loc2_:IQueueVO = null;
         var _loc1_:* = undefined;
         if(this._isLoading)
         {
            return;
         }
         if(this._queueList.length == 0)
         {
            if(this.isAuto == false)
            {
            }
            return;
         }
         this._isLoading = true;
         this._queueList = this._queueList.sort(compareFunc);
         _loc2_ = this._queueList[0];
         if(needCheckCache)
         {
            _loc1_ = this.checkCache(_loc2_);
            if(_loc1_)
            {
               _loc2_.isReady = true;
               _loc2_.parent = _loc1_;
               this.showReadyItemFromSame(_loc2_,_loc1_);
               return;
            }
         }
         this.exectue(this._queueList[0]);
      }
      
      private function compareFunc(param1:IQueueVO, param2:IQueueVO) : int
      {
         if(param1.priority > param2.priority)
         {
            return -1;
         }
         if(param1.priority < param2.priority)
         {
            return 1;
         }
         return 0;
      }
      
      public function showReadyItemFromSame(param1:IQueueVO, param2:IQueueVO) : void
      {
      }
      
      protected function exectue(param1:IQueueVO) : void
      {
      }
      
      protected function handleComplete() : void
      {
         var _loc1_:IQueueVO = this._queueList.shift();
         _loc1_.isReady = true;
         _loc1_.isProcessing = false;
         if(_loc1_.url == "../assets/fashionEffects/xianyu_wk_skeleton.json")
         {
            _loc1_;
         }
         this._list[_loc1_.url] = _loc1_;
         this.showReadyItem(_loc1_);
         this._isLoading = false;
         this._start();
      }
      
      protected function handleSameComplete() : void
      {
         var _loc1_:IQueueVO = this._queueList.shift();
         _loc1_.isReady = true;
         _loc1_.isProcessing = false;
         this.showReadyItem(_loc1_);
         this._isLoading = false;
         this._start();
      }
      
      protected function handleError() : void
      {
         this._isLoading = false;
         var _loc1_:IQueueVO = this._queueList[0];
         _loc1_.errorTotalNum += 1;
         if(_loc1_.errorTotalNum >= 3)
         {
            stopLoad(_loc1_);
         }
         this._start();
      }
      
      protected function stopLoad(param1:IQueueVO) : void
      {
         param1.errorTotalNum = 0;
         this._queueList.shift();
         this._errorList.push(param1);
         handleErrorEvent(param1);
      }
      
      protected function handleErrorEvent(param1:IQueueVO) : void
      {
      }
      
      protected function checkCache(param1:IQueueVO) : IQueueVO
      {
         var _loc2_:IQueueVO = _list[param1.url];
         if(_loc2_ && _loc2_.isRemove == false && _loc2_.isReady)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function showReadyItem(param1:IQueueVO) : void
      {
         if(param1.onCompleteFunc != null)
         {
            param1.onCompleteFunc.apply(null,[param1]);
         }
      }
   }
}

