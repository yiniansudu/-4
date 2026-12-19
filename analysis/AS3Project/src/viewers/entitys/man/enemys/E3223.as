package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3223 extends MonsterEntity
   {
      
      private var _sons:Vector.<Entity> = new Vector.<Entity>();
      
      public function E3223()
      {
         super();
      }
      
      override public function addSon(param1:Entity) : void
      {
         _sons.push(param1);
         super.addSon(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         var _loc2_:int = 0;
         if(param1.summonMonster > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _sons.length)
            {
               if(_sons[_loc2_].userVo.configVo.id == param1.summonMonster)
               {
                  return;
               }
               _loc2_++;
            }
         }
         super.checkZhaoHuan(param1);
      }
      
      private function checkSons() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _sons.length)
         {
            if(_sons[_loc1_].isDie || _sons[_loc1_].deleted)
            {
               _sons.splice(_loc1_,1);
               break;
            }
            _loc1_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         checkSons();
      }
      
      override protected function onCreatePOSAtZhaoHuan(param1:Vector2D, param2:SkillConfigVO, param3:Object) : void
      {
         super.onCreatePOSAtZhaoHuan(param1,param2,param3);
         if(param1.x <= this.screenRange.x)
         {
            param1.x = this.screenRange.x;
         }
         else if(param1.x >= this.screenRange.x + this.screenRange.width - 100)
         {
            param1.x = this.screenRange.x + this.screenRange.width - 100;
         }
      }
   }
}

