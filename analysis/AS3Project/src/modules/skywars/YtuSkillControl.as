package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class YtuSkillControl extends SkillControl
   {
      
      public function YtuSkillControl(param1:SWSKillEntity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:int, param8:RigidBody)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override protected function Destroy1() : void
      {
         var _loc1_:SWManEntity = null;
         var _loc2_:SkillConfigVO = null;
         if(this.skillConfigVo.subs.length > 0)
         {
            _loc1_ = this._parent.getParent() as SWManEntity;
            if(_loc1_)
            {
               _loc2_ = this.skillConfigVo.subs[0];
               _loc1_.addSKillEntity(_loc2_.assetLink[0],_loc2_,this._parent.position,true,this._parent.userVo.campId);
            }
         }
         super.Destroy1();
      }
   }
}

