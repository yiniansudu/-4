package models.proxys
{
   import com.game.engine.character.ActionState;
   import models.managers.ManModelManager;
   import models.managers.SkillModelManager;
   import models.vo.ManConfigVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   
   public class MonsterProxy extends BasicConfigProxy
   {
      
      public static const NAME:String = "MonsterProxy";
      
      private var _mansVec:Vector.<ManConfigVO> = new Vector.<ManConfigVO>();
      
      private var _initSkilled:Boolean;
      
      public function MonsterProxy(param1:Object = null)
      {
         super("MonsterProxy",param1);
      }
      
      public static function getIsJson() : Boolean
      {
         return MonsterProxy(ApplicationFacade.getInstance().retrieveProxy("MonsterProxy")).dataIsObject;
      }
      
      override protected function load(param1:String) : void
      {
         if(_dataItem)
         {
            if(!dataIsObject)
            {
               parseAll(new XML(_dataItem.fzDict["Monster.xml"]));
            }
            else
            {
               parseJson(_dataItem.fzDict["Monster.xml"]);
            }
         }
      }
      
      override protected function parseAll(param1:XML) : void
      {
         this.data = param1;
         for each(var _loc2_:XML in param1.RECORD)
         {
            parse(_loc2_);
         }
      }
      
      override protected function parse(param1:XML) : void
      {
         var _loc2_:MonsterConfigVO = new MonsterConfigVO();
         _loc2_.buildFormXML(param1);
         buildSkill(_loc2_);
         ManModelManager.getIns().addManConfig(_loc2_,"monster");
      }
      
      protected function buildSkill(param1:RoleConfigVO) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:SkillConfigVO = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         _loc6_ = 0;
         while(_loc6_ < ActionState.ATTACK_NAMES.length)
         {
            _loc5_ = ActionState.ATTACK_NAMES[_loc6_];
            _loc2_ = int(param1[_loc5_]);
            if(_loc2_ > 0)
            {
               _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
               if(!_loc3_)
               {
                  throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
               }
               RoleConfigVO(param1).buildSkills(_loc3_,_loc5_);
               if(_loc3_.subSkillID[0] > 0)
               {
                  _loc2_ = int(_loc3_.subSkillID[0]);
                  _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
                  if(!_loc4_)
                  {
                     throw new Error("找不到技能:" + _loc2_ + "_" + param1.name);
                  }
                  _loc3_.sub = _loc4_;
                  _loc4_.parent = _loc3_;
                  RoleConfigVO(param1).buildSkills(_loc4_,_loc5_ + "_sub");
               }
            }
            _loc6_++;
         }
         _loc2_ = int(MonsterConfigVO(param1).dieSkill);
         _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
         RoleConfigVO(param1).buildSkills(_loc3_,"die");
         _loc2_ = int(MonsterConfigVO(param1).protectSkill);
         _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
         RoleConfigVO(param1).buildSkills(_loc3_,"protect");
         _loc2_ = int(MonsterConfigVO(param1).appearSkill);
         _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc2_);
         RoleConfigVO(param1).buildSkills(_loc3_,"appear");
      }
      
      public function getMonsterConfigVoById(param1:int) : MonsterConfigVO
      {
         var _loc2_:Object = null;
         var _loc3_:MonsterConfigVO = null;
         if(dataIsObject)
         {
            _loc2_ = this.getData();
            if(_loc2_[param1])
            {
               _loc3_ = new MonsterConfigVO();
               _loc3_.buildFormXML(_loc2_[param1]);
               buildSkill(_loc3_);
               ManModelManager.getIns().addManConfig(_loc3_,"monster");
               return _loc3_;
            }
         }
         return null;
      }
   }
}

