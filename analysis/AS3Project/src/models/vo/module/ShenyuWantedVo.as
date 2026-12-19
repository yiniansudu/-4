package models.vo.module
{
   import com.game.utils.VoBasic;
   import models.managers.VipModelManager;
   
   public class ShenyuWantedVo extends VoBasic
   {
      
      public var id:int;
      
      public var ticket:int;
      
      public var weekNum:int;
      
      public var dailyMax:int;
      
      public var shenyuRefreshTicket:int;
      
      public function ShenyuWantedVo()
      {
         super();
      }
      
      public function get weekNumber() : int
      {
         return weekNum + VipModelManager.getIns().vipVo.ShenyuWanted;
      }
   }
}

