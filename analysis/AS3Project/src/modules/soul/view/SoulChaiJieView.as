package modules.soul.view
{
   import flash.text.TextField;
   import models.vo.module.SoulResolveVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   
   public class SoulChaiJieView extends SoulBasicView
   {
      
      public var isKeep:Boolean;
      
      protected var checkboxSz:McCheckBox;
      
      protected var txtTipTop:TextField;
      
      protected var txtTip:TextField;
      
      public function SoulChaiJieView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("chaijiePanel");
         checkboxSz = new McCheckBox();
         checkboxSz.buttonmc = mainPanel["checkbox"];
         checkboxSz.isButtonModel = true;
         checkboxSz.addEvent();
         checkboxSz.newAddEventListener("event-up",onUseProp);
         this.createProp();
         txtTipTop = this.createTextField(150,432,306,23,"center",16,16777215,false);
         txtTip = this.createTextField(203,470,306,23,"left",16,0,false);
      }
      
      protected function createProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(0,0,3,1,0,0);
         var _loc2_:Array = ["魂器","魂器","道具"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc4_++;
         }
         this.setFristPropBody();
         var _loc3_:Array = [];
         _loc4_ = 1;
         while(_loc4_ < propMessage.array.length)
         {
            _loc3_.push(propMessage.array[_loc4_]);
            _loc4_++;
         }
         Unify.displayRank(_loc3_,2,15,0,247,286);
      }
      
      protected function updateProp1() : void
      {
         var _loc1_:PropBody = propMessage.propBodys[1];
         this.imageIsGray(_loc1_.prop,!this.isKeep);
      }
      
      protected function onUseProp(param1:MoonEvent) : void
      {
         this.isKeep = checkboxSz.index > 0;
         this.updateProp1();
      }
      
      override public function updateItem(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:ItemVo = null;
         this.currItemVo = null;
         this.removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            _loc2_.icon.visible = true;
            _loc4_++;
         }
         this.update();
         if(param1)
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(param1);
            this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc3_);
         }
      }
      
      override public function update() : void
      {
         var _loc2_:PropBody = null;
         var _loc1_:int = 0;
         var _loc3_:SoulResolveVo = null;
         if(currPropBody && currPropBody.prop)
         {
            _loc2_ = propMessage.propBodys[1];
            _loc2_.addPropByItemVo(new ItemVo(currItemVo.id));
            _loc2_.icon.visible = false;
            this.updateProp1();
            _loc1_ = currItemVo.level;
            _loc3_ = Unify.vo(currItemVo.id + "_" + _loc1_,"SoulResolve.xml");
            _loc2_ = propMessage.propBodys[2];
            _loc2_.addPropByItemVo(new ItemVo(Number(_loc3_.itemId),0));
            _loc2_.addFenShu(_loc3_.itemNum.replace(",","-"));
            _loc2_.icon.visible = false;
            this.show("checkbox");
            txtTip.text = Unify.tip(926);
            txtTipTop.text = "返还灵魂：" + _loc3_.consumeSpirit;
         }
         else
         {
            txtTip.text = "";
            txtTipTop.text = "";
            this.hide("checkbox");
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            if(_loc2_ == propMessage.propBodys[1] && _loc2_.prop.filters.length > 0)
            {
               TipsManager.getIns().removeTips();
               TipsManager.getIns().showSimple(TipsManager.white(Unify.tip(929)),_loc2_);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

