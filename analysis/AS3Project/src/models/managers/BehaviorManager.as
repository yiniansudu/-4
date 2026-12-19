package models.managers
{
   import com.game.engine.ai.behaviors.interfaceclass.ICompositeNode;
   import com.game.engine.ai.behaviors.node.BaseNode;
   import com.game.engine.ai.behaviors.node.CompositeNode;
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.Singleton;
   import com.game.utils.StringUtils;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.ai.AITree;
   import models.proxys.MAIProxy;
   import models.vo.AIConfigVO;
   import models.vo.AINode;
   import models.vo.BehaviorConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   
   public class BehaviorManager extends Singleton implements IAnimatable
   {
      
      private var _behavior:Dictionary = new Dictionary();
      
      private var _ais:Dictionary = new Dictionary();
      
      private var _AIs:Vector.<AITree> = new Vector.<AITree>();
      
      private var _time:int = 0;
      
      public function BehaviorManager()
      {
         super();
      }
      
      public static function getIns() : BehaviorManager
      {
         return Singleton.getIns(BehaviorManager);
      }
      
      public static function init() : void
      {
      }
      
      public function addBehaVO(param1:BehaviorConfigVO) : void
      {
         _behavior[param1.id] = param1;
      }
      
      public function getBehaVOById(param1:Number) : BehaviorConfigVO
      {
         var _loc2_:BehaviorConfigVO = null;
         if(!_behavior[param1])
         {
            _loc2_ = MAIProxy.getBehavior(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return _behavior[param1];
      }
      
      public function addAI(param1:AIConfigVO) : void
      {
         _ais[param1.id] = param1;
      }
      
      public function removeAIByEntity(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _AIs.length)
         {
            if(_AIs[_loc2_] && Entity(_AIs[_loc2_].input).userVo.entitieId == param1)
            {
               _AIs[_loc2_] = null;
               break;
            }
            _loc2_++;
         }
      }
      
      public function createAIByAIid(param1:int, param2:PlayerEntity) : AITree
      {
         if(param1 <= 0)
         {
            return null;
         }
         var _loc3_:AIConfigVO = _ais[param1];
         if(!_loc3_)
         {
            _loc3_ = MAIProxy.getAI(param1);
         }
         if(!_loc3_)
         {
            throw new Error("找不到ai_" + param1);
         }
         return createAI(_loc3_,param2);
      }
      
      public function createAI(param1:AIConfigVO, param2:PlayerEntity) : AITree
      {
         var _loc3_:AITree = new AITree(param2);
         buildAINode(param1.node,_loc3_,_loc3_);
         _AIs.push(_loc3_);
         return _loc3_;
      }
      
      private function buildAINode(param1:AINode, param2:CompositeNode, param3:CompositeNode) : void
      {
         var _loc9_:BaseNode = null;
         var _loc11_:int = 0;
         var _loc8_:AINode = null;
         var _loc4_:BehaviorConfigVO = null;
         var _loc10_:String = null;
         var _loc7_:String = null;
         var _loc6_:Class = null;
         var _loc5_:BaseNode = null;
         _loc11_ = 0;
         while(_loc11_ < param1.children.length)
         {
            _loc8_ = param1.children[_loc11_];
            _loc4_ = getBehaVOById(_loc8_.id);
            if(!_loc4_)
            {
               throw new Error("找不到 BehaviorConfig id=" + _loc8_.id);
            }
            _loc10_ = _loc4_.type;
            _loc10_ = StringUtils.toUpperCaseFirst(_loc10_);
            _loc7_ = "models.ai." + _loc4_.name + _loc10_ + "Node";
            _loc6_ = getDefinitionByName(_loc7_) as Class;
            _loc5_ = new _loc6_();
            param2.addNode(_loc5_);
            _loc5_.nodeName = _loc4_.name;
            _loc5_.root = param3;
            _loc5_.data = _loc4_;
            _loc5_.input = param3.input;
            if(_loc9_)
            {
               _loc9_.next = _loc5_;
            }
            _loc9_ = _loc5_;
            if(_loc5_ is ICompositeNode)
            {
               buildAINode(_loc8_,_loc5_ as CompositeNode,param3);
            }
            _loc11_++;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         _time += param1;
         var _loc2_:int = -1;
         if(_time >= 100)
         {
            _time -= 100;
            _loc3_ = 0;
            while(_loc3_ < _AIs.length)
            {
               if(_AIs[_loc3_])
               {
                  _AIs[_loc3_].execute(null);
               }
               else
               {
                  _loc2_ = _loc3_;
               }
               _loc3_++;
            }
         }
         if(_loc2_ > -1)
         {
            _AIs.splice(_loc2_,1);
         }
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _AIs.length)
         {
            _AIs[_loc1_] = null;
            _loc1_++;
         }
         _AIs.length = 0;
         _time = 0;
      }
   }
}

