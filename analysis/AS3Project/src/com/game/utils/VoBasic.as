package com.game.utils
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class VoBasic
   {
      
      public static var ClassDescribes:Dictionary = new Dictionary();
      
      private var thisOb:Object;
      
      private var _className:String;
      
      public function VoBasic()
      {
         super();
         _className = getQualifiedClassName(this);
         if(ClassDescribes[_className])
         {
            thisOb = ClassDescribes[_className];
         }
         else
         {
            thisOb = DescribeClass.describe_flash(this);
            ClassDescribes[_className] = thisOb;
         }
      }
      
      public function updateFromObject(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            try
            {
               this[_loc2_] = param1[_loc2_];
            }
            catch(error:Error)
            {
            }
         }
      }
      
      public function buildFromObject(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         for(var _loc2_:String in thisOb)
         {
            if(param1.hasOwnProperty(_loc2_) != false)
            {
               _loc3_ = param1[_loc2_];
               if(_loc3_)
               {
                  _loc4_ = _loc3_.split(",");
                  if(param1[_loc2_] == "Array")
                  {
                     this[_loc2_] = _loc4_;
                  }
                  else if(param1[_loc2_] == "int")
                  {
                     this[_loc2_] = int(_loc3_);
                  }
                  else if(param1[_loc2_] != "flash.utils::Dictionary")
                  {
                     try
                     {
                        this[_loc2_] = param1[_loc2_];
                     }
                     catch(error:Error)
                     {
                     }
                     continue;
                  }
               }
            }
         }
      }
      
      public function buildFormXMLAttr(param1:XML) : void
      {
         thisOb = DescribeClass.describe_flash(this);
         for(var _loc2_:String in thisOb)
         {
            try
            {
               this[_loc2_] = param1.@[_loc2_];
            }
            catch(err:Error)
            {
            }
         }
      }
      
      public function buildFormXML(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         for(var _loc2_:String in thisOb)
         {
            var xmlText:XMLList = param1[_loc2_].text();
            var value:String = xmlText;
            if(value)
            {
               var fieldType:String = thisOb[_loc2_];
               if(fieldType == "Array")
               {
                  this[_loc2_] = value.split(",");
               }
               else if(fieldType == "int")
               {
                  this[_loc2_] = int(value);
               }
               else if(fieldType == "flash.geom::Point")
               {
                  var coordinates:Array = value.split(",");
                  this[_loc2_] = new Point(coordinates[0],coordinates[1]);
               }
               else if(fieldType == "__AS3__.vec::Vector.<int>")
               {
                  var values:Vector.<int> = new Vector.<int>();
                  for each(var element:String in value.split(","))
                  {
                     values.push(int(element));
                  }
                  this[_loc2_] = values;
               }
               else
               {
                  this[_loc2_] = xmlText;
               }
               if(typeof this[_loc2_] == "boolean")
               {
                  this[_loc2_] = value == "true" || Number(xmlText) > 0;
               }
            }
         }
      }
      
      public function cloneToObject() : Object
      {
         var _loc1_:Object = {};
         for(var _loc2_:String in thisOb)
         {
            _loc1_[_loc2_] = this[_loc2_];
         }
         return _loc1_;
      }
   }
}

