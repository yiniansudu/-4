package com.game.net.interfaceClass
{
   public interface IQueueVO
   {
      
      function set url(param1:String) : void;
      
      function get url() : String;
      
      function set priority(param1:int) : void;
      
      function get priority() : int;
      
      function get isReady() : Boolean;
      
      function set isReady(param1:Boolean) : void;
      
      function get errorTotalNum() : int;
      
      function set errorTotalNum(param1:int) : void;
      
      function set data(param1:*) : void;
      
      function get data() : *;
      
      function set channel(param1:int) : void;
      
      function get channel() : int;
      
      function destory() : void;
      
      function set parent(param1:IQueueVO) : void;
      
      function get isProcessing() : Boolean;
      
      function set isProcessing(param1:Boolean) : void;
      
      function set onCompleteFunc(param1:Function) : void;
      
      function set onProgressFunc(param1:Function) : void;
      
      function get onCompleteFunc() : Function;
      
      function get onProgressFunc() : Function;
      
      function get isRemove() : Boolean;
   }
}

