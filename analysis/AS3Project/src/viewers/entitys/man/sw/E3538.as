package viewers.entitys.man.sw
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.SkillConfigVO;
   import modules.skywars.SWManEntity;
   
   public class E3538 extends SWManEntity
   {
      
      private var _rect:Rectangle = new Rectangle(480,400,440,130);
      
      private var _end:Boolean;
      
      private var _attind:int = 41;
      
      public function E3538()
      {
         super();
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc5_:Vector2D = null;
         if(param1 == 41)
         {
            _loc6_ = skillConfigVo;
            _loc6_.arrow = 1;
            _loc4_ = param2.clone();
            _loc5_ = Vector2D.right;
            _loc6_.assetLink = ["attack1_1"];
            param2 = _loc4_.clone();
            param2.x += -88;
            param2.y += -82;
            addSkillEntity(_loc6_,param2,_loc5_,null,561,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += -88;
            param2.y += -35;
            addSkillEntity(_loc6_,param2,_loc5_,null,891,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += -43;
            param2.y += -123;
            addSkillEntity(_loc6_,param2,_loc5_,null,1221,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += 20;
            param2.y += -101;
            addSkillEntity(_loc6_,param2,_loc5_,null,1551,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += 38;
            param2.y += -46;
            addSkillEntity(_loc6_,param2,_loc5_,null,1749,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += -3;
            param2.y += 5;
            addSkillEntity(_loc6_,param2,_loc5_,null,2013,getHatredEntity());
            _loc5_ = Vector2D.right;
            param2 = _loc4_.clone();
            param2.x += -59;
            param2.y += -4;
            addSkillEntity(_loc6_,param2,_loc5_,null,2508,getHatredEntity());
         }
         else
         {
            super.RelaseSkill(param1,param2,param3);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function setPath(param1:Vector.<Vector2D>) : void
      {
         super.setPath(param1);
      }
   }
}

