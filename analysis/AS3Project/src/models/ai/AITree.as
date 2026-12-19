package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.ai.behaviors.node.CompositeNode;
   import viewers.entitys.man.PlayerEntity;
   
   public class AITree extends CompositeNode
   {
      
      public static const stepTime:int = 100;
      
      private var target:PlayerEntity;
      
      private var _p:PatrolSelNode;
      
      private var _s:SeekSelNode;
      
      private var _a:AttackSeqSeqNode;
      
      private var _atts:Vector.<AttackSeqSeqNode> = new Vector.<AttackSeqSeqNode>();
      
      private var _aiDelayTime:Number = 0;
      
      public function AITree(param1:PlayerEntity)
      {
         AttackSelSelNode;
         FleeSelNode;
         GetHpConNode;
         GetHurtingConNode;
         GetInAttackRangeConNode;
         GetManOnViewConNode;
         GotoAttack1AcNode;
         GotoAttack2AcNode;
         GotoPatrolAcNode;
         GotoSeekAcNode;
         GotoWaitAcNode;
         PatrolSelNode;
         GetInSeekRangeConNode;
         GotoSkill1AcNode;
         GotoSkill2AcNode;
         GotoSkill3AcNode;
         GetNoAttackingConNode;
         AttackSeqSeqNode;
         GotoNextWithHurtAcNode;
         GotoAwayAcNode;
         GotoRandAttackAcNode;
         GetNoThreatConNode;
         SeekSelNode;
         GetHasThreatConNode;
         GetInAttack1RangeConNode;
         GetInAttack2RangeConNode;
         GetInAttack3RangeConNode;
         GetInAttack4RangeConNode;
         GetInSkill1RangeConNode;
         GetInSkill2RangeConNode;
         GetInSkill4RangeConNode;
         GetAttCDConNode;
         GotoSkill1RangeAcNode;
         GotoSkill2RangeAcNode;
         GetInSkill3RangeConNode;
         GotoWalkBackAcNode;
         RandChildSelNode;
         GotoAttack1RangeAcNode;
         GotoAttack2RangeAcNode;
         GotoSkill3RangeAcNode;
         GotoSkill4RangeAcNode;
         GotoSkill4AcNode;
         GotoAoyiSkillRangeAcNode;
         GetInSkill5RangeConNode;
         GotoSkill5AcNode;
         GotoSkill5RangeAcNode;
         GetInAoyiSkillRangeConNode;
         GetAoyiSkillCDConNode;
         GotoAttack3AcNode;
         GotoAttack3RangeAcNode;
         GotoAttack4AcNode;
         GotoAttack4RangeAcNode;
         GotoFollowAcNode;
         GotoJumpAcNode;
         GetSkill1CDConNode;
         GetSkill2CDConNode;
         GetSkill3CDConNode;
         GetSkill4CDConNode;
         GetSkill5CDConNode;
         GetAoyiSkillCDConNode;
         GotoAoyiSkillAcNode;
         GotoFollowPathAcNode;
         GetNoInWalkRectRangeConNode;
         GetInWalkRectRangeConNode;
         GotoWalkInRectRangeAcNode;
         GotoOutByAngleAcNode;
         GetCanSkillConNode;
         GetHasAoyiSkillConNode;
         GetChildNumConNode;
         super();
         this.input = param1;
         this.target = param1;
         this.root = this;
      }
      
      override public function addNode(param1:INode) : void
      {
         super.addNode(param1);
         if(param1 is PatrolSelNode)
         {
            _p = param1 as PatrolSelNode;
         }
         else if(param1 is SeekSelNode)
         {
            _s = param1 as SeekSelNode;
         }
         else if(param1 is AttackSeqSeqNode)
         {
            _atts.push(param1);
            if(!_a)
            {
               _a = param1 as AttackSeqSeqNode;
            }
         }
      }
      
      override public function execute(param1:Object) : void
      {
         var _loc3_:AttackSeqSeqNode = null;
         var _loc5_:int = 0;
         var _loc2_:Boolean = false;
         if(_aiDelayTime < target.userVo.configVo.aiDelay)
         {
            _aiDelayTime += 100;
            return;
         }
         if(this.target.isReadyCanAI == false || this.target.assetDict == null)
         {
            reChild();
            return;
         }
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _childNodes.length)
         {
            _loc2_ = _childNodes[_loc5_].checkCondition();
            if(childNodes[_loc5_] is AttackSeqSeqNode)
            {
               if(_loc2_)
               {
                  _a = _childNodes[_loc5_] as AttackSeqSeqNode;
               }
               if(AttackSeqSeqNode(childNodes[_loc5_]).isDoAction == true)
               {
                  _loc3_ = AttackSeqSeqNode(childNodes[_loc5_]);
               }
            }
            if(!_loc2_)
            {
               _loc4_++;
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            _loc4_ = 0;
            _a = _loc3_;
         }
         if(!_a || _a.isDoAction == false)
         {
            if(_p && _p.conditionResult && _p.isDoAction == false)
            {
               _p.execute(this.target);
            }
            if(_s && _s.conditionResult && _s.isDoAction == false)
            {
               _s.execute(this.target);
            }
         }
         if(_a && _a.conditionResult && _a.isDoAction == false)
         {
            _a.execute(this.target);
         }
         if(_loc4_ == _childNodes.length && target.isHurting == false)
         {
            if(_s)
            {
               _s.execute(this.target);
            }
         }
      }
      
      private function reChild() : void
      {
         var _loc1_:int = 0;
         if(_a)
         {
            _a.isDoAction = false;
         }
         if(_p)
         {
            _p.isDoAction = false;
         }
         if(_s)
         {
            _s.isDoAction = false;
         }
         PlayerEntity(input).keyboard.reset();
         PlayerEntity(input).keyControl.reset();
      }
      
      public function getAttackRange() : Array
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _atts.length)
         {
            _loc1_ = _atts[_loc2_].conditionResult;
            if(_loc1_)
            {
               return _atts[_loc2_].getFirstAttackRange();
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getAttackRange2() : Array
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         _loc2_ = 0;
         if(_loc2_ >= 1)
         {
            if(_a)
            {
               return _a.getFirstAttackRange();
            }
            return null;
         }
         return _atts[_loc2_].getFirstAttackRange();
      }
      
      public function getCanAttack() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _atts.length)
         {
            _loc1_ = _atts[_loc2_].conditionResult;
            if(_loc1_)
            {
               return _loc1_;
            }
            _loc2_++;
         }
         return false;
      }
   }
}

