package viewers.container
{
   import modules.utils.PercentText;
   import flash.events.MouseEvent;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.BuffSceneVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.buff.PropBuff;
   import org.moon.TipsManager;
   import viewers.component.ViewerBasic;
   
   public class BuffViewer extends ViewerBasic
   {
      
      private var propBuffs:Vector.<PropBuff> = new Vector.<PropBuff>();
      
      private var _inTown:Boolean;
      
      public function BuffViewer()
      {
         super();
      }
      
      private function removeBuff() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBuff = null;
         _loc2_ = 0;
         while(_loc2_ < propBuffs.length)
         {
            _loc1_ = propBuffs[_loc2_];
            _loc1_.removeEventListener("mouseMove",onMouseMove);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         propBuffs.length = 0;
         TipsManager.getIns().removeTips();
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         var _loc6_:PropBuff = param1.currentTarget as PropBuff;
         var _loc4_:Array = _loc6_.vo.describe.split(";");
         if(_loc4_.length == 1)
         {
            TipsManager.getIns().showSimple(TipsManager.white(_loc4_[0]),_loc6_);
            return;
         }
         var _loc5_:String = " " + _loc4_[0];
         var _loc2_:String = " " + _loc4_[1];
         if(_loc6_.buff.consumeType == 0)
         {
            if(_loc2_.split("{").length > 1)
            {
               _loc2_ = _loc2_.split("{")[0] + Math.ceil(_loc6_.buff.time / 1000 / 60) + "分钟";
            }
            else
            {
               _loc2_ = "";
            }
         }
         else if(_loc5_.split("num").length == 2)
         {
         }
         if(_loc5_.split("{").length > 1)
         {
            if(BuffModelManager.getIns().typeIsPercent(_loc6_.vo.isPercent))
            {
               _loc5_ = _loc5_.split("{")[0] + PercentText.ratio(getbuffValue(_loc6_.vo.buffEffect));
            }
            else
            {
               _loc5_ = _loc5_.split("{")[0] + getbuffValue(_loc6_.vo.buffEffect) + "点";
            }
         }
         var _loc3_:String = TipsManager.white(_loc5_) + "<br>" + TipsManager.white(_loc2_);
         TipsManager.getIns().showSimple(_loc3_,_loc6_);
      }
      
      private function getbuffValue(param1:Number) : Number
      {
         return param1 > 0 ? param1 : param1 * -1;
      }
      
      private function seat(param1:int, param2:int) : void
      {
         var _loc8_:int = 0;
         var _loc3_:BuffSceneVo = null;
         var _loc4_:BuffSceneConfigVo = null;
         var _loc5_:PropBuff = null;
         var _loc7_:Array = [];
         var _loc6_:int = 0;
         _loc8_ = 0;
         for(; _loc8_ < BuffSceneManager.getIns().buffSceneVos.length; _loc8_++)
         {
            _loc3_ = BuffSceneManager.getIns().buffSceneVos[_loc8_];
            _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc3_.configId);
            if(_loc4_.ctype > 0 && _loc7_.indexOf(_loc4_.ctype) < 0)
            {
               _loc7_.push(_loc4_.ctype);
            }
            else if(_loc4_.ctype > 0 && _loc7_.indexOf(_loc4_.ctype) > -1)
            {
               continue;
            }
            _loc5_ = new PropBuff(0,false,_loc3_);
            this.addChild(_loc5_);
            _loc5_.addEventListener("mouseMove",onMouseMove);
            _loc5_.x = param1 + 30 * _loc6_;
            _loc5_.y = param2;
            propBuffs.push(_loc5_);
            _loc6_++;
         }
      }
      
      public function buffInTown() : void
      {
         removeBuff();
         seat(100,70);
         _inTown = true;
         this.visible = true;
         if(UserModelManager.getIns().townID == 0)
         {
            this.visible = false;
         }
      }
      
      public function buffInBattle() : void
      {
         removeBuff();
         seat(85,75);
         _inTown = false;
         this.visible = false;
      }
      
      public function delBuff(param1:BuffSceneVo) : void
      {
         if(_inTown)
         {
            buffInTown();
         }
         else
         {
            buffInBattle();
         }
      }
      
      public function addBuff() : void
      {
         if(_inTown)
         {
            buffInTown();
         }
         else
         {
            buffInBattle();
         }
      }
   }
}

