package modules.double11
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.FeedDogVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.double11.model.Double11Manager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class Double11Module extends ModuleBasic
   {
      
      protected var propBody:PropBody;
      
      protected var propMess0:PropMessage;
      
      protected var propMess1:PropMessage;
      
      protected var propMess2:PropMessage;
      
      protected var lockIcon:MovieClip;
      
      protected var txtLike:TextField;
      
      protected var total:int = 5;
      
      public function Double11Module()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "double11";
         mainContent = getMovieClip("mainPanel");
         this.addChild(mainContent);
         lockIcon = this.getMc("lockIcon");
         this.createTitleText(380,309,182,"",209,"center",16,16777215,true,6367765);
         txtLike = this.createTextField(240,319,40,28,"center",20,16772469);
         this.propMess0 = this.createPropBodyMessage(443,205,1);
         propBody = this.propMess0.propBodys[0];
         this.propMess1 = this.createPropBodyMessage(313,373,total,total,28);
         this.propMess2 = this.createPropBodyMessage(313,445,total,total,28);
         this.setData();
         this.update();
      }
      
      public function setData() : void
      {
         var _loc7_:int = 0;
         var _loc6_:FeedDogVo = null;
         var _loc1_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:PropBody = null;
         var _loc4_:PropBody = null;
         var _loc5_:Array = Unify.vos("FeedDog.xml");
         Unify.arraySortByParam(_loc5_,"id");
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            _loc1_ = _loc6_.itemId.split(";");
            _loc3_ = _loc6_.num.split(";");
            _loc2_ = propMess1.propBodys[_loc7_];
            _loc4_ = propMess2.propBodys[_loc7_];
            this.setPropBody(_loc2_,_loc1_[0],_loc3_[0],_loc6_.id,0);
            this.setPropBody(_loc4_,_loc1_[1],_loc3_[1],_loc6_.id,1);
            _loc7_++;
         }
         this.propBody.addPropByItemVo(new ItemVo(Double11Manager.getIns().helpVo.itemId));
         this.addPropBodyEvent(propMess0);
         this.addPropBodyEvent(propMess1);
         this.addPropBodyEvent(propMess2);
      }
      
      private function setPropBody(param1:PropBody, param2:int, param3:int, param4:int, param5:*) : void
      {
         param1.addPropByItemVo(new ItemVo(param2,param3));
         param1.setIcon(this.getMovieClip("lock"),-4,-4);
         param1.data.id = param4;
         param1.data.index = param5;
         MovieClip(param1.icon).stop();
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:PropBody = null;
         var _loc1_:int = Double11Manager.getIns().helpVo.itemId;
         var _loc4_:Object = Unify.getFmAndFzById(_loc1_);
         propBody.addFenShu(_loc4_.show,_loc4_.color);
         var _loc5_:int = Double11Manager.getIns().like;
         txtLike.text = String(_loc5_);
         _loc6_ = 0;
         while(_loc6_ < total)
         {
            _loc2_ = propMess1.propBodys[_loc6_];
            _loc3_ = propMess2.propBodys[_loc6_];
            _loc1_ = Number(_loc2_.data.id);
            this.updatePropBody(_loc2_,_loc1_,0);
            this.updatePropBody(_loc3_,_loc1_,1);
            _loc6_++;
         }
         if(Double11Manager.getIns().isOpen2)
         {
            this.lockIcon.visible = false;
            this.getDisplay("btn_buy").visible = false;
         }
      }
      
      private function updatePropBody(param1:PropBody, param2:int, param3:*) : void
      {
         var _loc6_:MovieClip = null;
         var _loc5_:int = Double11Manager.getIns().like;
         var _loc4_:MovieClip = MovieClip(param1.icon);
         var _loc7_:Boolean = Double11Manager.getIns().getRewardById(param2,param3);
         if(_loc7_)
         {
            _loc4_.visible = true;
            _loc4_.gotoAndStop(2);
            if(param1.data.light)
            {
               param1.data.light.visible = false;
               param1.data.light = null;
            }
         }
         else if(param3 == 0 || param3 == 1 && Double11Manager.getIns().isOpen2)
         {
            if(_loc5_ >= param2)
            {
               _loc4_.visible = false;
               if(param1.data.light == null)
               {
                  _loc6_ = this.getMovieClip("light");
                  _loc6_.mouseEnabled = false;
                  _loc6_.mouseChildren = false;
                  param1.parent.addChild(_loc6_);
                  param1.data.light = _loc6_;
                  _loc6_.x = param1.x - 2;
                  _loc6_.y = param1.y - 2;
               }
            }
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
         else if(_loc2_.data.light)
         {
            this.backFunction({
               "id":_loc2_.data.id,
               "i":_loc2_.data.index
            });
         }
      }
      
      override public function destroy() : void
      {
         this.removePropBodyAll(propMess0);
         this.removePropBodyAll(propMess1);
         this.removePropBodyAll(propMess2);
         super.destroy();
      }
   }
}

