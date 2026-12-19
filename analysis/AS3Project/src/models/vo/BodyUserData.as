package models.vo
{
   import viewers.entitys.Entity;
   
   public class BodyUserData
   {
      
      public var entity:Entity;
      
      public var group:String;
      
      public var collisionMask:int;
      
      public var data:*;
      
      public var group2:int;
      
      public var body:Object;
      
      public var gameObject:*;
      
      public function BodyUserData()
      {
         super();
      }
   }
}

