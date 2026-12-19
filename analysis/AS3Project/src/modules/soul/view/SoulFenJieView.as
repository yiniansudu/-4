package modules.soul.view
{
   import flash.text.TextField;
   import models.vo.module.SoulBeadVo;
   import models.vo.module.SoulResolveVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class SoulFenJieView extends SoulBasicView
   {
      
      protected var txtTip:TextField;
      
      public var isSoulBead:Boolean;
      
      public function SoulFenJieView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("fenjiePanel");
         this.createProp();
         txtTip = this.createTextField(158,470,306,23,"center",16,0,false);
      }
      
      protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(280,165,2,1,0,70);
         var _loc2_:Array = ["",""];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      override public function updateItem(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         this.currItemVo = null;
         this.removePropBodyAll(propMessage);
         _loc3_ = 0;
         while(_loc3_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            _loc2_.icon.visible = true;
            _loc3_++;
         }
         this.update();
      }
      
      override public function update() : void
      {
         var _loc2_:int = 0;
         var _loc4_:SoulResolveVo = null;
         var _loc1_:PropBody = null;
         var _loc3_:Array = null;
         if(currPropBody && currPropBody.prop)
         {
            isSoulBead = false;
            _loc2_ = currItemVo.level;
            _loc4_ = Unify.vo(currItemVo.id + "_" + _loc2_,"SoulResolve.xml");
            _loc1_ = propMessage.propBodys[1];
            _loc1_.addPropByItemVo(new ItemVo(_loc4_.itemId.split(";")[0],0));
            _loc1_.icon.visible = false;
            _loc3_ = _loc4_.itemNum.split(";");
            _loc3_.push(_loc1_.prop.Name);
            txtTip.text = txtTip.text = Unify.tip(925,_loc3_);
         }
         else
         {
            txtTip.text = "";
         }
      }
      
      override protected function addSoulBead(param1:ItemVo) : void
      {
         var _loc2_:Array = null;
         var _loc6_:Array = null;
         var _loc10_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:PropBody = null;
         var _loc7_:ItemVo = null;
         var _loc8_:SoulBeadVo = Unify.vo(param1.id,"SoulBead.xml");
         var _loc5_:int = _loc8_.id;
         var _loc4_:int = _loc8_.resolveId;
         this.clear();
         if(_loc4_ > 0)
         {
            isSoulBead = true;
            _loc2_ = [_loc5_,_loc4_];
            _loc6_ = [1,_loc8_.resolveNum];
            _loc6_ = _loc6_.concat(_loc8_.composeNum.split(";"));
            _loc10_ = [];
            _loc9_ = 0;
            while(_loc9_ < 2)
            {
               _loc3_ = propMessage.propBodys[_loc9_];
               _loc7_ = new ItemVo();
               _loc7_.id = int(_loc2_[_loc9_]);
               _loc7_.count = int(_loc6_[_loc9_]);
               _loc3_.addPropByItemVo(_loc7_);
               _loc9_++;
            }
            this.addPropBodyEvent(propMessage);
            txtTip.text = "消耗：" + _loc8_.resolveSpirit + "灵魂";
         }
         else
         {
            this.alert(0,"不可以分解");
         }
      }
      
      override public function get param() : Object
      {
         var _loc1_:Object = null;
         if(isSoulBead)
         {
            _loc1_ = {"targetId":propMessage.propBodys[0].prop.ID};
         }
         else
         {
            _loc1_ = {"entityId":entityId};
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

