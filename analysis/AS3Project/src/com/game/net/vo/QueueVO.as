package com.game.net.vo
{
   import com.game.net.interfaceClass.IQueueVO;
   import com.game.utils.VoBasic;
   
   public class QueueVO extends VoBasic implements IQueueVO
   {
      
      private var _priority:int = 0;
      
      private var _isReady:Boolean;
      
      private var _errorTotalNum:int;
      
      private var _callBackFunction:Function;
      
      private var _data:*;
      
      private var _isProcessing:Boolean;
      
      private var _url:String;
      
      private var _onCompleteFunc:Function;
      
      private var _onProgressFunc:Function;
      
      private var _isRemove:Boolean = false;
      
      private var _parent:IQueueVO;
      
      private var _channel:int = 0;
      
      public function QueueVO()
      {
         super();
      }
      
      public function get isReady() : Boolean
      {
         return _isReady;
      }
      
      public function set isReady(param1:Boolean) : void
      {
         _isReady = param1;
      }
      
      public function get errorTotalNum() : int
      {
         return _errorTotalNum;
      }
      
      public function set errorTotalNum(param1:int) : void
      {
         _errorTotalNum = param1;
      }
      
      public function set callBackFunction(param1:Function) : void
      {
         _callBackFunction = param1;
      }
      
      public function get callBackFunction() : Function
      {
         return _callBackFunction;
      }
      
      public function set data(param1:*) : void
      {
         _data = param1;
      }
      
      public function get data() : *
      {
         return _data;
      }
      
      public function get isProcessing() : Boolean
      {
         return _isProcessing;
      }
      
      public function set isProcessing(param1:Boolean) : void
      {
         _isProcessing = param1;
      }
      
      public function destory() : void
      {
         _isRemove = true;
         _isReady = false;
         _errorTotalNum = 0;
         _callBackFunction = null;
         _data = null;
      }
      
      public function set parent(param1:IQueueVO) : void
      {
         _parent = param1;
      }
      
      public function set url(param1:String) : void
      {
         _url = param1;
      }
      
      public function get url() : String
      {
         return _url;
      }
      
      public function set onCompleteFunc(param1:Function) : void
      {
         _onCompleteFunc = param1;
      }
      
      public function set onProgressFunc(param1:Function) : void
      {
         _onProgressFunc = param1;
      }
      
      public function get onCompleteFunc() : Function
      {
         return _onCompleteFunc;
      }
      
      public function get onProgressFunc() : Function
      {
         return _onProgressFunc;
      }
      
      public function get isRemove() : Boolean
      {
         return _isRemove;
      }
      
      public function get parent() : IQueueVO
      {
         return _parent;
      }
      
      public function set priority(param1:int) : void
      {
         _priority = param1;
      }
      
      public function get priority() : int
      {
         return _priority;
      }
      
      public function set channel(param1:int) : void
      {
         _channel = param1;
      }
      
      public function get channel() : int
      {
         return _channel;
      }
   }
}

