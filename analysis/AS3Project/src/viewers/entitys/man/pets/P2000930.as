package viewers.entitys.man.pets
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2000930 extends PetEntity
   {
      
      private var _aoyiSkill:SkillConfigVO;
      
      public function P2000930()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:PlayerEntity = null;
         var _loc14_:int = 0;
         if(param1 == "effect1_1")
         {
            param4 = false;
            _loc15_ = this.userVo.getHatredEntity();
            if(_loc15_)
            {
               _loc14_ = param3.y;
               param3 = _loc15_.position.clone();
               param3.y = _loc14_;
            }
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         if(!_aoyiSkill)
         {
            _aoyiSkill = skillConfigVo;
         }
         var _loc3_:int = 0;
         var _loc2_:int = BattleModelManager.getIns().viewPort.x + 145;
         var _loc1_:int = this.position.y;
         BattleMap(BattleMap.Ins).camera.stagePort;
         while(_loc3_ < 4)
         {
            GameFrame.juggler.delayCall(addAoyiSkill1,810,_loc2_,_loc1_);
            _loc3_++;
            _loc2_ += 225;
         }
      }
      
      private function addAoyiSkill1(param1:int, param2:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:Vector2D = new Vector2D(param1,param2);
         this.addSKillEntity(_aoyiSkill.assetLink[0],_aoyiSkill,_loc3_,false,this.userVo.campId);
      }
   }
}

