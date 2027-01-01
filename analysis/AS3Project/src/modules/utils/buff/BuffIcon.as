package modules.utils.buff
{
   import modules.utils.PercentText;
   import com.game.net.AssetItem;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.BuffModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.BuffVO;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   
   public class BuffIcon extends IconBasic
   {
      
      private var url:String;
      
      public var buff:BuffVO;
      
      private var _txtNum:TextField;
      
      public function BuffIcon(param1:String, param2:BuffVO)
      {
         this.buff = param2;
         super(param1);
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
         if(stage)
         {
            onAddedToStage(null);
         }
         else
         {
            addEventListener("addedToStage",onAddedToStage);
         }
      }
      
      private function addTip() : void
      {
         var _loc2_:String = null;
         var _loc4_:BuffSceneConfigVo = null;
         var _loc3_:String = null;
         var _loc1_:String = null;
         if(buff.sceBuff)
         {
            _loc4_ = ItemVoManager.getIns().getBuffSceneConfigVoById(this.buff.sceBuff.configId);
            _loc3_ = " " + _loc4_.describe.split(";")[0];
            _loc1_ = " " + _loc4_.describe.split(";")[1];
            if(buff.sceBuff.consumeType == 0)
            {
               if(_loc1_.split("{").length > 1)
               {
                  _loc1_ = _loc1_.split("{")[0] + Math.ceil(buff.sceBuff.time / 1000 / 60) + "分钟";
               }
               else
               {
                  _loc1_ = "";
               }
            }
            else if(_loc3_.split("num").length == 2)
            {
            }
            if(_loc3_.split("{").length > 1)
            {
               if(BuffModelManager.getIns().typeIsPercent(_loc4_.isPercent))
               {
                  _loc3_ = _loc3_.split("{")[0] + PercentText.ratio(getbuffValue(_loc4_.buffEffect));
               }
               else
               {
                  _loc3_ = _loc3_.split("{")[0] + getbuffValue(_loc4_.buffEffect) + "点";
               }
            }
            _loc2_ = TipsManager.white(_loc3_) + "<br>" + TipsManager.white(_loc1_);
            TipsManager.getIns().showSimple(_loc2_,this);
         }
         else if(buff.config.describe)
         {
            _loc2_ = TipsManager.white(buff.config.describe);
            TipsManager.getIns().showSimple(_loc2_,this);
         }
      }
      
      private function getbuffValue(param1:Number) : Number
      {
         return param1 > 0 ? param1 : param1 * -1;
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddedToStage);
         this.addEventListener("mouseMove",onMouseMove);
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         addTip();
      }
      
      override public function destroy() : void
      {
         this.removeEventListener("mouseMove",onMouseMove);
         TipsManager.getIns().removeTips();
         super.destroy();
      }
      
      public function createNum(param1:String) : void
      {
         var _loc3_:TextFormat = null;
         var _loc2_:GlowFilter = null;
         if(!_txtNum)
         {
            _txtNum = new TextField();
            _txtNum.width = 30;
            _txtNum.height = 30;
            _txtNum.x = 0;
            _txtNum.y = 11;
            _txtNum.mouseEnabled = false;
            addChild(_txtNum);
            _loc3_ = new TextFormat("FZCuYuan-M03S",12,16777215);
            _loc3_.align = "right";
            _loc3_.font = "FZCuYuan-M03S";
            _loc2_ = new GlowFilter(0,1,2,2,2);
            _txtNum.filters = [_loc2_];
            _txtNum.defaultTextFormat = _loc3_;
            _txtNum.selectable = false;
         }
         _txtNum.text = param1;
      }
   }
}

