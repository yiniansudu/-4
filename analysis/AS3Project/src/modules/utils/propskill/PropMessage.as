package modules.utils.propskill
{
   import modules.basic.BasicSprite;
   
   public class PropMessage extends BasicSprite
   {
      
      protected var _propBodys:Vector.<PropBodySkill> = new Vector.<PropBodySkill>();
      
      public function PropMessage(param1:Class = null, param2:int = 1, param3:int = 0, param4:Number = 0, param5:Number = 0)
      {
         var _loc6_:PropBodySkill = null;
         var _loc7_:int = 0;
         super();
         if(param1 != null)
         {
            _loc7_ = 0;
            while(_loc7_ < param2)
            {
               _loc6_ = new PropBodySkill(new param1());
               this.addChild(_loc6_);
               _loc6_.x = int(_loc7_ % param3) * (param4 + _loc6_.width);
               _loc6_.y = int(_loc7_ / param3) * (param5 + _loc6_.height);
               _propBodys.push(_loc6_);
               _loc7_++;
            }
         }
      }
      
      public function get propBodys() : Vector.<PropBodySkill>
      {
         return _propBodys;
      }
      
      public function removePropAll() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _propBodys.length)
         {
            _propBodys[_loc1_].removeProp();
            _propBodys[_loc1_].removeLock();
            _propBodys[_loc1_].removeLearnBtn();
            _loc1_++;
         }
      }
      
      override public function dispose() : void
      {
         if(_propBodys)
         {
            for each(var _loc1_:PropBodySkill in _propBodys)
            {
               _loc1_.removeFromParent(true);
               _loc1_ = null;
            }
            _propBodys.length = 0;
            _propBodys = null;
         }
      }
   }
}

