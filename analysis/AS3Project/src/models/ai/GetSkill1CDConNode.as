package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import models.vo.BehaviorConfigVO;
   import viewers.entitys.man.ManEntity;
   
   public class GetSkill1CDConNode extends ConditionNode
   {
      
      private var _totalTime:Number = -100;
      
      private var _cd:int;
      
      public function GetSkill1CDConNode()
      {
         super();
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
         _totalTime = data.value[0];
      }
      
      protected function getCD(param1:String) : Object
      {
         if(!ManEntity(this.input).userVo.skillCD)
         {
            ManEntity(this.input).userVo.skillCD = {};
         }
         if(ManEntity(this.input).userVo.skillCD.hasOwnProperty(param1) == false)
         {
            ManEntity(this.input).userVo.skillCD[param1] = {"cd":0};
         }
         return ManEntity(this.input).userVo.skillCD[param1];
      }
      
      protected function get sk() : Object
      {
         return getCD("effect1");
      }
      
      override protected function onExecute(param1:Boolean) : void
      {
         super.onExecute(param1);
         if(sk && sk.cd <= 0)
         {
            sk.cd = _totalTime;
         }
      }
      
      override public function checkCondition() : Boolean
      {
         sk.cd -= 100;
         if(sk.cd < 0)
         {
            sk.cd = 0;
         }
         var _loc1_:Boolean = sk.cd == 0;
         if(_loc1_)
         {
         }
         return _loc1_;
      }
   }
}

