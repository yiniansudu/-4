package models.vo
{
   import com.game.utils.VoBasic;
   
   public class AIConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var node:AINode;
      
      public function AIConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:AINode = null;
         super.buildFormXML(param1);
         node = new AINode();
         node.children = [];
         node.parent = null;
         for each(var _loc4_:XML in param1.nodes.node)
         {
            _loc2_ = Number(_loc4_.id.toString());
            _loc3_ = new AINode();
            _loc3_.id = _loc2_;
            _loc3_.parent = node;
            node.children.push(_loc3_);
            _loc3_.children = [];
            build(_loc4_,_loc3_);
         }
      }
      
      private function build(param1:XML, param2:AINode) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:AINode = null;
         for each(var _loc5_:XML in param1.nodes.node)
         {
            _loc3_ = Number(_loc5_.id.toString());
            _loc4_ = new AINode();
            _loc4_.children = [];
            _loc4_.id = _loc3_;
            _loc4_.parent = param2;
            build(_loc5_,_loc4_);
            param2.children.push(_loc4_);
         }
      }
   }
}

