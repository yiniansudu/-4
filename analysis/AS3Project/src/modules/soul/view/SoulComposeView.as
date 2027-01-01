package modules.soul.view
{
   import modules.utils.PercentText;
   import com.greensock.TweenMax;
   import flash.text.TextField;
   import models.managers.ClickRoleHead;
   import models.vo.module.SoulBeadVo;
   import models.vo.module.SoulComposeVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class SoulComposeView extends SoulBasicView
   {
      
      protected var txtName:TextField;
      
      protected var txtCurr:TextField;
      
      protected var txtMoney:TextField;
      
      protected var txtPro:TextField;
      
      protected var vo:SoulComposeVo;
      
      protected var sbvos:Array = [];
      
      public var isSoulBead:Boolean = false;
      
      public function SoulComposeView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("composePanel");
         this.createProp();
         this.createText();
         sbvos = Unify.vos("SoulBead.xml");
         this.update();
      }
      
      protected function createProp() : void
      {
         var _loc1_:int = 0;
         propMessage = this.createPropBodyMessage(0,0,5,1,0,0);
         this.setFristPropBody();
         var _loc2_:Array = [];
         _loc1_ = 1;
         while(_loc1_ < propMessage.array.length)
         {
            _loc2_.push(propMessage.array[_loc1_]);
            _loc1_++;
         }
         this.updateItems(_loc2_,3);
      }
      
      protected function createText() : void
      {
         txtName = TextManager.createTextField(251,335,121,24,"center",17,16777062,true);
         txtCurr = TextManager.createTextMultiline(207,375,210,110,16,0,true);
         txtMoney = TextManager.createTextField(158,475,121,24,"center",16,0);
         txtPro = TextManager.createTextField(346,475,121,24,"center",16,0);
         this.addChild(txtName);
         this.addChild(txtCurr);
         this.addChild(txtPro);
         this.addChild(txtMoney);
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc3_:Object = null;
         if(!param1.entityId)
         {
            super.addPropBody(param1);
            return;
         }
         if(vo && vo.type == 1)
         {
            _loc5_ = 0;
            while(_loc5_ < propMessage.array.length)
            {
               _loc2_ = propMessage.array[_loc5_];
               if(_loc5_ > 0)
               {
                  if(_loc2_.prop)
                  {
                     _loc4_ = _loc2_.prop.itemVo;
                     if(param1.id === _loc4_.id)
                     {
                        _loc2_.addPropByItemVo(param1.clone,3,3);
                        _loc3_ = Unify.getShowFmFz(_loc4_.id,_loc4_.count,vo.type);
                        _loc2_.addFenShu(_loc3_.numFormat,_loc3_.color);
                        _loc2_.alpha = 1;
                        TweenMax.resumeAll();
                        TweenMax.to(_loc2_.prop,0.1,{"alpha":0});
                        TweenMax.to(_loc2_.prop,0.2,{
                           "alpha":1,
                           "delay":0.2
                        });
                     }
                  }
               }
               _loc5_++;
            }
         }
      }
      
      override public function updateItem(param1:Object) : void
      {
         var _loc8_:ItemVo = null;
         var _loc11_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:Object = null;
         var _loc9_:Object = null;
         if(param1 == null)
         {
            this.clear();
            return;
         }
         isSoulBead = false;
         vo = Unify.vo(param1.bookId,"SoulCompose.xml");
         var jsonString:String = JSON.stringify(param1);
         var jsonString2:String = JSON.stringify(vo);
         LocalHold.showMsg("[*]传参魂器法宝1" + jsonString + "\n vo解析：" + jsonString2);
         var _loc2_:Array = vo.itemId.split(",");
         var _loc5_:Array = vo.num.split(",");
         this.removePropBodyAll(propMessage);
         _loc11_ = 0;
         while(_loc11_ < propMessage.array.length)
         {
            _loc3_ = propMessage.array[_loc11_];
            _loc3_.visible = false;
            if(_loc11_ == 0)
            {
               _loc8_ = new ItemVo();
               _loc8_.id = vo.id;
               _loc8_.count = 1;
               _loc3_.addPropByItemVo(_loc8_,3,3);
               _loc3_.visible = true;
               currPropBody = _loc3_;
               LocalHold.showMsg("[*]合成魂器法宝操作的id-0：" + _loc8_.id);
            }
            else
            {
               _loc8_ = new ItemVo();
               _loc8_.id = int(_loc2_[_loc11_ - 1]);
               LocalHold.showMsg("[*]合成魂器法宝操作的id-1：" + _loc8_.id);
               _loc8_.count = int(_loc5_[_loc11_ - 1]);
               if(_loc8_.id > 0)
               {
                  _loc3_.addPropByItemVo(_loc8_,3,3);
                  _loc3_.visible = true;
                  _loc4_ = Unify.getShowFmFz(_loc8_.id,_loc8_.count,vo.type);
                  if(vo.type == 1)
                  {
                     if(_loc4_.hasItem)
                     {
                        _loc8_ = ClickRoleHead.playerInfo.soulBag.getItemLowById(_loc8_.id);
                        _loc3_.addPropByItemVo(_loc8_,3,3);
                     }
                  }
                  _loc3_.addFenShu(_loc4_.numFormat,_loc4_.color);
               }
            }
            _loc11_++;
         }
         this.addPropBodyEvent(propMessage);
         txtName.text = vo.name;
         var _loc7_:Object = currPropBody.prop.soulVo || currPropBody.prop.magicweaponVo;
         var _loc10_:Array = AttributeValue.getNameValues(_loc7_,0);
         var _loc6_:String = "";
         if(vo.type == 0)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               _loc9_ = _loc10_[_loc11_];
               _loc6_ += TipsManager.setColor(_loc9_.name + _loc9_.sign + _loc9_.num + "\n","#fff8b9");
               _loc11_++;
            }
         }
         txtCurr.htmlText = TipsManager.align(_loc6_);
         txtMoney.text = "消耗：" + vo.consumeSpirit + "灵魂";
         txtPro.text = "成功率：" + PercentText.ratio(vo.probability);
         _loc10_ = [];
         _loc11_ = 1;
         while(_loc11_ < propMessage.array.length)
         {
            _loc10_.push(propMessage.array[_loc11_]);
            _loc11_++;
         }
         this.updateItems(_loc10_,_loc2_.length);
      }
      
      protected function updateItems(param1:*, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBody = null;
         _loc4_ = 0;
         while(_loc4_ < propMessage.array.length)
         {
            _loc3_ = propMessage.array[_loc4_];
            _loc3_.visible = false;
            if(_loc4_ <= param2)
            {
               _loc3_.visible = true;
            }
            _loc4_++;
         }
         Unify.displayRank(param1,4,15,0,167 + (4 - param2) * 38,274);
      }
      
      override public function clear() : void
      {
         this.removePropBodyAll(propMessage);
         txtName.text = txtCurr.text = txtMoney.text = txtPro.text = "";
      }
      
      override public function update() : void
      {
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
      }
      
      override public function get param() : Object
      {
         var _loc2_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         var _loc3_:ItemVo = null;
         if(isSoulBead == true)
         {
            return {"targetId":propMessage.propBodys[0].prop.ID};
         }
         _loc2_ = {"id":vo.id};
         if(vo.type == 1)
         {
            _loc4_ = [];
            _loc5_ = 0;
            while(_loc5_ < propMessage.array.length)
            {
               _loc1_ = propMessage.array[_loc5_];
               if(_loc5_ > 0)
               {
                  if(_loc1_.prop)
                  {
                     _loc3_ = _loc1_.prop.itemVo;
                     _loc4_.push(_loc3_.entityId);
                  }
               }
               _loc5_++;
            }
            _loc2_["material"] = _loc4_;
         }
         return _loc2_;
      }
      
      public function get checkLevel() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:ItemVo = null;
         if(vo.type == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < propMessage.array.length)
            {
               _loc1_ = propMessage.array[_loc3_];
               if(_loc1_.prop)
               {
                  _loc2_ = _loc1_.prop.itemVo;
                  if(_loc2_.level > 0)
                  {
                     return false;
                  }
               }
               _loc3_++;
            }
         }
         return true;
      }
      
      public function get type() : int
      {
         return vo.type;
      }
      
      public function updateSoulBead() : void
      {
         stoneItemVo = ClickRoleHead.playerInfo.soulBeadBag.getItemLowById(stoneItemVo.id);
         if(stoneItemVo)
         {
            addSoulBead(stoneItemVo);
         }
         else
         {
            this.clear();
         }
      }
      
      override protected function addSoulBead(param1:ItemVo) : void
      {
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc11_:Array = null;
         var _loc13_:Array = null;
         var _loc10_:PropBody = null;
         var _loc5_:ItemVo = null;
         var _loc3_:Object = null;
         var _loc7_:SoulBeadVo = Unify.vo(param1.id,"SoulBead.xml");
         var _loc4_:int = _loc7_.id;
         var _loc2_:int = _loc7_.resolveId > 0 ? _loc7_.resolveId : _loc4_;
         var _loc6_:int = -1;
         var _loc12_:int = int(sbvos.length);
         this.clear();
         _loc8_ = 0;
         while(_loc8_ < _loc12_)
         {
            _loc7_ = sbvos[_loc8_];
            if(_loc7_.composeId == _loc4_ + ";" + _loc2_)
            {
               _loc6_ = _loc7_.id;
               break;
            }
            _loc8_++;
         }
         if(_loc6_ > 0)
         {
            isSoulBead = true;
            _loc9_ = [_loc6_,_loc4_,_loc2_];
            _loc11_ = [1];
            _loc11_ = _loc11_.concat(_loc7_.composeNum.split(";"));
            txtName.text = _loc7_.name;
            _loc13_ = [];
            this.removePropBodyAll(propMessage);
            _loc8_ = 0;
            while(_loc8_ < 3)
            {
               _loc10_ = propMessage.propBodys[_loc8_];
               _loc5_ = new ItemVo();
               _loc5_.id = int(_loc9_[_loc8_]);
               _loc5_.count = int(_loc11_[_loc8_]);
               _loc10_.addPropByItemVo(_loc5_);
               if(_loc8_ > 0)
               {
                  _loc3_ = Unify.getShowFmFz(_loc5_.id,_loc5_.count,2);
                  _loc10_.addFenShu(_loc3_.numFormat,_loc3_.color);
                  _loc13_.push(_loc10_);
               }
               _loc8_++;
            }
            this.addPropBodyEvent(propMessage);
            this.updateItems(_loc13_,2);
            txtMoney.text = "消耗：" + _loc7_.composeSpirit + "灵魂";
            txtPro.text = "成功率：100%";
            if(_loc4_ == _loc2_)
            {
               if(ClickRoleHead.playerInfo.soulBeadBag.getItemNumById(_loc4_) == 1)
               {
                  _loc10_.addFenShu("0/1",16711680);
               }
            }
         }
         else
         {
            this.alert(0,"不可以合成");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

