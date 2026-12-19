package models.vo.wing
{
   import models.vo.players.ItemVo;
   
   public class WingItemVo extends ItemVo
   {
      
      public var faceList:Array = [];
      
      public function WingItemVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         hpMax = mpMax = atk = phyDef = magRes = reduceMagDef = hit = dodge = null;
         critical = toughness = lucky = guardian = reHP = reMP = soar = sprint = null;
         suckBlood = backLash = null;
         super.buildFromObject(param1);
         if(param1.faceList)
         {
            faceList = param1.faceList;
         }
         if(param1.featherInfo)
         {
            featherInfo = param1.featherInfo;
         }
      }
   }
}

