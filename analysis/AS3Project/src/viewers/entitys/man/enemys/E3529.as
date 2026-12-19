package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   
   public class E3529 extends LZEntity
   {
      
      private var devLocal__time:Number = 0;
      
      public function E3529()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         devLocal__time += param1;
         if(devLocal__time >= 1000)
         {
            devLocal__time -= 1000;
            _loc2_ = -this.userVo.hpMax * 0.05;
            this.userVo.updateHP(_loc2_,true);
         }
      }
      
      override public function buildFromVO(param1:UserVO, param2:ManConfigVO) : void
      {
         super.buildFromVO(param1,param2);
         this.userVo.canNotAddBuff = true;
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_parent)
         {
            BuffModelManager.getIns().delByconfigId(_parent.userVo.entitieId,5006101);
            BuffModelManager.getIns().delByconfigId(_parent.userVo.entitieId,5006201);
         }
      }
   }
}

