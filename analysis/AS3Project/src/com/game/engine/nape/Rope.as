package com.game.engine.nape
{
   import nape.constraint.ConstraintList;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import nape.phys.BodyType;
   import nape.phys.Compound;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class Rope
   {
      
      private var _space:Space;
      
      private var _startBody:Body;
      
      private var _endBody:Body;
      
      private var _segmentNum:int;
      
      private var rope:Compound;
      
      private var joinList:ConstraintList;
      
      private var startVec:Vec2;
      
      private var endVec:Vec2;
      
      private var _segmentWidth:int;
      
      private var _segmentHeight:int;
      
      private var _bodyList:BodyList;
      
      private var _segmentDis:int;
      
      public function Rope(param1:Space, param2:Body, param3:Body, param4:int, param5:int, param6:int, param7:int)
      {
         var _loc8_:int = 0;
         super();
         this._segmentDis = param7;
         _segmentHeight = param6;
         _segmentWidth = param5;
         _segmentNum = param4;
         _endBody = param3;
         _startBody = param2;
         _space = param1;
         startVec = param2.position.copy();
         endVec = param3.position.copy();
         rope = new Compound();
         init();
         _loc8_ = 0;
         while(_loc8_ < param4)
         {
            addSegment();
            _loc8_++;
         }
      }
      
      public function get bodyList() : BodyList
      {
         return _bodyList;
      }
      
      private function addSegment() : void
      {
         var _loc4_:Vec2 = startVec.copy();
         _loc4_.x = _loc4_.x + _segmentDis;
         var _loc2_:Body = new Body(BodyType.DYNAMIC,_loc4_);
         var _loc3_:Polygon = new Polygon(Polygon.box(_segmentWidth,_segmentHeight));
         _loc2_.shapes.add(_loc3_);
         _loc2_.space = this._space;
         var _loc5_:PivotJoint = joinList.at(0) as PivotJoint;
         _loc5_.body1 = _loc2_;
         _loc5_.anchor1 = Vec2.weak(_segmentWidth / 2,0);
         var _loc1_:PivotJoint = new PivotJoint(_startBody,_loc2_,Vec2.weak(),Vec2.weak(-_segmentDis / 2));
         _loc1_.compound = rope;
         joinList.unshift(_loc1_);
         _loc1_.space = this._space;
         bodyList.unshift(_loc2_);
         _loc1_.ignore = true;
      }
      
      private function init() : void
      {
         var _loc1_:PivotJoint = new PivotJoint(_startBody,_endBody,Vec2.weak(),Vec2.weak());
         _loc1_.compound = rope;
         joinList = new ConstraintList();
         joinList.unshift(_loc1_);
         _loc1_.space = this._space;
         _bodyList = new BodyList();
      }
   }
}

