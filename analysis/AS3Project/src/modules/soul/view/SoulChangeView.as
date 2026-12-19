package modules.soul.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McRLPageBar;
   
   public class SoulChangeView extends SoulBasicView
   {
      
      protected var txtTip:TextField;
      
      protected var others:Array = [];
      
      protected var onePage:int = 4;
      
      protected var propBar:McRLPageBar;
      
      protected var numberBar:McNumberBar;
      
      protected var soulBeads:Array = [];
      
      protected var light:MovieClip;
      
      protected var targetPB:PropBody;
      
      protected var targetId:Number;
      
      public function SoulChangeView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("changePanel");
         this.createProp();
         txtTip = this.createTextField(186,385,243,23,"center",16,0,false);
         this.createTitleText(247,528,117,"",934,"center",16,0);
         propBar = new McRLPageBar();
         propBar.setMcButton(this.getMc("btn1"),this.getMc("btn2"),onePage,3);
         propBar.newAddEventListener("chage",onPropBar);
         numberBar = new McNumberBar();
         numberBar.setMcButton(this.getMc("btn_1"),this.getMc("btn_2"),onePage,3);
         numberBar.addTextItem(mainPanel["txt_sl"]);
         numberBar.newAddEventListener("chage",onNumberBar);
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.gotoAndStop(1);
      }
      
      protected function onPropBar(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = propBar.currentPage - 1;
         if(this.contains(light))
         {
            this.removeChild(light);
         }
         _loc5_ = 0;
         while(_loc5_ < onePage)
         {
            _loc2_ = others[_loc5_];
            removeProp(_loc2_);
            this.removePropEvent(_loc2_);
            _loc4_ = onePage * _loc3_ + _loc5_;
            if(_loc4_ < soulBeads.length)
            {
               addProp(_loc2_,soulBeads[_loc4_]);
            }
            _loc5_++;
         }
      }
      
      protected function onNumberBar(param1:MoonEvent) : void
      {
         this.updateText();
      }
      
      protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:int = onePage + 1;
         propMessage = this.createPropBodyMessage(0,0,_loc1_,1);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            if(_loc3_ == 0)
            {
               _loc2_.x = 280;
               _loc2_.y = 165;
               _loc2_.addEquipName("");
               currPropBody = _loc2_;
            }
            else
            {
               _loc2_.addEquipName("");
               others.push(_loc2_);
            }
            _loc3_++;
         }
         Unify.displayRank(others,onePage,15,0,170,294);
      }
      
      protected function addProp(param1:PropBody, param2:ItemVo) : void
      {
         param1.icon.visible = false;
         param1.addPropByItemVo(param2);
         this.addPropEvent(param1);
         this.addLight(param1);
      }
      
      protected function removeProp(param1:PropBody) : void
      {
         param1.icon.visible = true;
         param1.removeProp();
         this.removePropEvent(param1);
      }
      
      public function updateMax() : void
      {
         numberBar.setCurrentPageAndUpdatePage(numberBar.totalPage);
      }
      
      override protected function addSoulBead(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         targetPB = null;
         currPropBody = propMessage.propBodys[0];
         addProp(currPropBody,param1);
         var _loc2_:Array = currPropBody.prop.soulBeadVo.exchangeId.split(";");
         soulBeads.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            soulBeads.push(new ItemVo(_loc2_[_loc3_]));
            _loc3_++;
         }
         propBar.setCurrentPageAndUpdatePage(1);
         numberBar.totalPage = Math.floor(param1.count / 3);
         numberBar.setCurrentPageAndUpdatePage(1);
         this.updateText();
      }
      
      protected function updateText() : void
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         if(targetPB)
         {
            if(targetPB.prop)
            {
               _loc1_ = numberBar.currentPage > 0 ? numberBar.currentPage : 1;
               _loc5_ = _loc1_ * 3;
               _loc3_ = currPropBody.prop.Name;
               _loc4_ = _loc1_;
               _loc2_ = targetPB.prop.Name;
               txtTip.text = "消耗" + _loc5_ + "个" + _loc3_ + "转换" + _loc4_ + "个" + _loc2_;
            }
         }
         else
         {
            txtTip.text = "";
         }
      }
      
      override public function get param() : Object
      {
         var _loc2_:String = currPropBody.prop.soulBeadVo.isZhu() ? "莲珠" : "魂石";
         if(!targetPB)
         {
            this.alert(0,"请选择一个想要的" + _loc2_);
            return null;
         }
         if(currPropBody.prop.itemVo.count < 3)
         {
            this.alert(0,"需要的" + _loc2_ + "数量不足");
            return null;
         }
         var _loc1_:int = numberBar.currentPage;
         return {
            "id":currPropBody.prop.ID,
            "targetId":targetId,
            "num":_loc1_
         };
      }
      
      protected function addLight(param1:PropBody) : void
      {
         if(targetPB && targetId === param1.prop.ID)
         {
            this.addChild(light);
            light.x = param1.x - 1.5;
            light.y = param1.y - 1.5;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            if(_loc2_ != propMessage.propBodys[0])
            {
               targetPB = _loc2_;
               targetId = targetPB.prop.ID;
               this.addLight(_loc2_);
               this.updateText();
            }
         }
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
      }
      
      public function initView() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propMessage.propBodys.length)
         {
            this.removeProp(propMessage.propBodys[_loc1_]);
            _loc1_++;
         }
         targetPB = null;
         txtTip.text = "";
         soulBeads.length = 0;
         if(this.contains(light))
         {
            this.removeChild(light);
         }
      }
      
      override public function clear() : void
      {
         numberBar.totalPage = 1;
         numberBar.setCurrentPageAndUpdatePage(1);
         propBar.setCurrentPageAndUpdatePage(1);
         if(this.contains(light))
         {
            this.removeChild(light);
         }
         targetPB = null;
         targetId = -1;
         soulBeads.length = 0;
         super.clear();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

