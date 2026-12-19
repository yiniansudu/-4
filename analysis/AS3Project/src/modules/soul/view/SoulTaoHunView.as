package modules.soul.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.SoulRefineVo;
   import models.vo.module.SoulVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class SoulTaoHunView extends SoulBasicView
   {
      
      protected var star:MovieClip;
      
      protected var expProgress:McProgressBar;
      
      protected var txtExp:TextField;
      
      protected var txtCurr:TextField;
      
      protected var txtNext:TextField;
      
      protected var txtMoney:TextField;
      
      protected var effect_exp:MovieClip;
      
      protected var light:MovieClip;
      
      protected var hasNum:Boolean;
      
      protected var hasSpirit:Boolean;
      
      protected var select:int = 0;
      
      public function SoulTaoHunView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClip("taohunPanel");
         star = new MovieClip();
         star.x = 290;
         star.y = 101;
         this.addChild(star);
         _loc2_ = 1;
         while(_loc2_ <= 18)
         {
            _loc1_ = this.getMovieClip("star");
            _loc1_.gotoAndStop(1);
            _loc1_.x = _loc2_ * 22;
            star.addChild(_loc1_);
            _loc2_++;
         }
         this.layoutStar(0);
         expProgress = this.getMcProgress(this.getMc("mc_exp"));
         this.createProp();
         this.createText();
         this.update();
         effect_exp = this.getMc("effect_exp");
         this.addChild(effect_exp);
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.gotoAndStop(2);
         light.mouseEnabled = false;
      }
      
      protected function createProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(0,0,3);
         var _loc3_:Array = [[279,165],[236,289],[321,289]];
         var _loc2_:Array = ["魂器","道具","道具"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc1_.x = _loc3_[_loc4_][0];
            _loc1_.y = _loc3_[_loc4_][1];
            _loc4_++;
         }
      }
      
      protected function createText() : void
      {
         txtExp = TextManager.createTextField(247,259,121,21,"center",14,16777215,true);
         txtCurr = TextManager.createTextMultiline(130,360,170,110,16,0,true);
         txtNext = TextManager.createTextMultiline(354,360,170,110,16,0,true);
         txtMoney = this.createTextField(248,467,161,23,"left",16,0,false);
         this.addChild(txtExp);
         this.addChild(txtCurr);
         this.addChild(txtNext);
         this.addChild(txtMoney);
      }
      
      protected function layoutStar(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < star.numChildren)
         {
            _loc2_ = star.getChildAt(_loc3_) as MovieClip;
            _loc2_.visible = false;
            if(_loc3_ < param1)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
         star.x = 290 - param1 * 22 / 2;
      }
      
      protected function showStar(param1:*) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < star.numChildren)
         {
            _loc2_ = star.getChildAt(_loc3_) as MovieClip;
            _loc2_.gotoAndStop(1);
            if(_loc3_ < param1 - 1)
            {
               _loc2_.gotoAndStop(2);
            }
            _loc3_++;
         }
      }
      
      override public function update() : void
      {
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:Array = null;
         var _loc9_:String = null;
         var _loc5_:int = 0;
         var _loc11_:Object = null;
         var _loc8_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc3_:Object = null;
         var _loc6_:int = 0;
         var _loc1_:SoulRefineVo = null;
         var _loc7_:SoulVo = null;
         var _loc13_:int = 0;
         if(currPropBody && currPropBody.prop)
         {
            _loc2_ = currItemVo.level;
            _loc10_ = currPropBody.prop.soulVo.quality;
            this.layoutStar(currPropBody.prop.soulVo.refineMax);
            this.showStar(_loc2_ + 1);
            _loc12_ = AttributeValue.getNameValues(currPropBody.prop.soulVo,_loc2_);
            _loc9_ = TipsManager.setColor(currPropBody.prop.Name + "：Lv" + _loc2_ + "\n","#ff7e00");
            _loc5_ = 0;
            while(_loc5_ < _loc12_.length)
            {
               _loc11_ = _loc12_[_loc5_];
               _loc9_ += TipsManager.setColor(_loc11_.name + _loc11_.sign + _loc11_.num + "\n","#fff8b9");
               _loc5_++;
            }
            txtCurr.htmlText = _loc9_;
            _loc5_ = 0;
            while(_loc5_ <= 1)
            {
               _loc8_ = propMessage.propBodys[_loc5_ + 1];
               _loc4_ = new ItemVo(Unify.vo("9_1_" + _loc5_,"SoulRefine.xml").refineItemId,1);
               _loc8_.addPropByItemVo(_loc4_);
               _loc8_.icon.visible = false;
               _loc3_ = Unify.getShowFmFz(_loc4_.id,_loc4_.count);
               _loc8_.addFenShu(_loc3_.numFormat,_loc3_.color);
               if(select == _loc5_)
               {
                  hasNum = _loc3_.hasItem;
               }
               _loc5_++;
            }
            _loc8_ = propMessage.propBodys[select + 1];
            this.addChild(this.light);
            this.light.x = _loc8_.x - 2;
            this.light.y = _loc8_.y - 2;
            _loc6_ = _loc2_ + 1;
            _loc1_ = Unify.vo(_loc10_ + "_" + _loc6_ + "_" + select,"SoulRefine.xml");
            if(_loc1_)
            {
               _loc7_ = currPropBody.prop.soulVo.cloneSoul;
               AttributeValue.reCountBasicValue(_loc7_,_loc2_);
               AttributeValue.reCountValue(_loc7_,_loc6_);
               _loc12_ = AttributeValue.getNameValues(_loc7_,_loc6_);
               _loc9_ = TipsManager.setColor(currPropBody.prop.Name + "：Lv" + _loc6_ + "\n","#ff7e00");
               _loc5_ = 0;
               while(_loc5_ < _loc12_.length)
               {
                  _loc11_ = _loc12_[_loc5_];
                  _loc9_ += TipsManager.setColor(_loc11_.name + _loc11_.sign + _loc11_.num + "\n","#fff8b9");
                  _loc5_++;
               }
               txtNext.htmlText = _loc9_;
               txtMoney.text = "消耗灵魂：" + _loc1_.consumeSpirit;
               hasSpirit = _loc1_.consumeSpirit < UserModelManager.getIns().getCurretPlayerInfo().spirit;
               _loc13_ = _loc1_.refineValue;
               if(_loc13_ > 0)
               {
                  expProgress.value = currItemVo.intensifyExp / _loc13_;
                  txtExp.text = currItemVo.intensifyExp + "/" + _loc13_;
               }
            }
            else
            {
               expProgress.value = 1;
               txtExp.text = "满级";
               txtNext.htmlText = _loc9_;
            }
         }
         else
         {
            txtCurr.text = txtNext.text = txtMoney.text = txtExp.text = "";
            expProgress.value = 0;
            this.layoutStar(0);
         }
      }
      
      override public function get isCanSend() : Boolean
      {
         if(!propMessage.propBodys[0].prop)
         {
            return false;
         }
         var _loc1_:Boolean = txtExp.text === "满级";
         if(_loc1_)
         {
            this.alert(0,"已经满级");
            return false;
         }
         if(!hasNum)
         {
            this.alert(0,"道具不足");
            return false;
         }
         if(!hasSpirit)
         {
            this.alert(0,"灵魂不足");
            return false;
         }
         return true;
      }
      
      override public function playEffect(param1:Object) : void
      {
         var _loc2_:MovieClip = effect_exp.mc;
         if(param1)
         {
            _loc2_.gotoAndStop(select == 0 ? 2 : 4);
         }
         else
         {
            _loc2_.gotoAndStop(select == 0 ? 1 : 3);
         }
         effect_exp.gotoAndPlay(1);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            if(_loc2_ == propMessage.propBodys[1] || _loc2_ == propMessage.propBodys[2])
            {
               this.select = _loc2_ == propMessage.propBodys[1] ? 0 : 1;
               this.update();
            }
         }
      }
      
      override public function clear() : void
      {
         super.clear();
         this.light.parent && this.light.parent.removeChild(this.light);
         this.select = 0;
      }
      
      override public function get param() : Object
      {
         var _loc1_:Object = {"entityId":entityId};
         if(currItemVo.data)
         {
            _loc1_["part"] = currItemVo.data.part;
            _loc1_["pNum"] = currItemVo.data.pNum || 1;
         }
         _loc1_["type"] = select;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

