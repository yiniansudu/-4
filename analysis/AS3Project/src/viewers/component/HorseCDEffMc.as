package viewers.component
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.utils.clearInterval;
   import models.managers.UserModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   
   public class HorseCDEffMc
   {
      
      private var _display:DisplayObject;
      
      private var sk:SkillConfigVO;
      
      private var mc:MovieClip;
      
      private var hinfo:HorseInfoVo;
      
      private var _inter:uint;
      
      private var z:MovieClip;
      
      private var uvo:UserVO;
      
      public function HorseCDEffMc(param1:MovieClip, param2:HorseInfoVo, param3:UserVO)
      {
         super();
         this.uvo = param3;
         this.mc = param1.cdTime;
         this.z = param1.zmc;
         this.hinfo = param2;
         _display = param1;
         param1.stop();
      }
      
      public function get display() : DisplayObject
      {
         return _display;
      }
      
      public function advanceTime() : void
      {
         var _loc2_:HorseInfoVo = null;
         if(hinfo.deleted)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(this.uvo.ps);
            if(_loc2_)
            {
               hinfo = _loc2_;
            }
         }
         var _loc1_:int = (hinfo.horseConfigVo.fatigueMax - hinfo.horseConfigVo.fatigue) / hinfo.horseConfigVo.fatigueMax * 100;
         mc.gotoAndStop(_loc1_);
         if(_loc1_ >= 100)
         {
            this.z.visible = true;
         }
         else
         {
            this.z.visible = false;
         }
      }
      
      public function destroy() : void
      {
         _display.parent.removeChild(_display);
         if(_inter)
         {
            clearInterval(_inter);
         }
      }
   }
}

