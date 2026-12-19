package modules.doubleNinthDay.view
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.EquipmentEvolveVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.doubleNinthDay.model.DNDProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class DNDAdvanceView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var propMessage:PropMessage;
      
      protected var vo:EquipmentEvolveVo;
      
      protected var itemEquip:ItemEquip;
      
      protected var propNum:int = 5;
      
      public var evolveEquipmentId:String = "";
      
      public var eName:String = "";
      
      public function DNDAdvanceView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("advancePanel");
         super.render();
         itemEquip = new ItemEquip(mainPanel["advanceCom"]);
         propMessage = this.createPropBodyMessage(0,0,propNum);
         mainPanel.addChild(propMessage);
         var _loc3_:Array = [];
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < propNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            if(_loc4_ < 2)
            {
               _loc1_.setPropBgVisible(false);
               _loc3_.push(_loc1_);
            }
            else
            {
               _loc2_.push(_loc1_);
            }
            _loc4_++;
         }
         Unify.displayRank(_loc3_,2,184,0,354,259);
         Unify.displayRank(_loc2_,3,21,0,436,359);
         setData();
      }
      
      private function setData() : void
      {
         var _loc10_:int = 0;
         var _loc6_:EquipmentEvolveVo = null;
         var _loc11_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:ItemVo = null;
         var _loc3_:Object = null;
         var _loc9_:Array = Unify.vos("EquipmentEvolve.xml");
         Unify.arraySortByParam(_loc9_,"order",true);
         vo = null;
         _loc10_ = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc6_ = _loc9_[_loc10_];
            if(Unify.currPlayer.equipsBag.getItemNumById(_loc6_.id) > 0)
            {
               vo = _loc6_;
               break;
            }
            _loc10_++;
         }
         var _loc2_:ItemVo = getBodyItem();
         if(_loc2_)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc9_.length)
            {
               _loc6_ = _loc9_[_loc10_];
               if(_loc6_.id == _loc2_.id)
               {
                  if(vo)
                  {
                     if(_loc2_.id > vo.id)
                     {
                        vo = _loc6_;
                     }
                  }
                  else
                  {
                     vo = _loc6_;
                  }
                  break;
               }
               _loc10_++;
            }
         }
         if(!vo)
         {
            vo = _loc9_[_loc9_.length - 1];
         }
         eName = ItemVoManager.getIns().getPropName(vo.id);
         var _loc1_:Array = [vo.id,vo.newEquipmentId];
         _loc1_ = _loc1_.concat(vo.evolvePropId.split(";"));
         if(vo.evolveEquipmentId)
         {
            _loc1_.push(vo.evolveEquipmentId);
         }
         _loc11_ = 0;
         while(_loc11_ < _loc1_.length)
         {
            propMessage.propBodys[_loc11_].addPropByItemVo(new ItemVo(_loc1_[_loc11_],0));
            _loc11_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc8_:Array = vo.evolvePropNum.split(";");
         var _loc4_:Array = [_loc1_[2],_loc1_[3]];
         propMessage.propBodys[4].visible = !!vo.evolveEquipmentId;
         if(vo.evolveEquipmentId)
         {
            _loc8_.push(1);
            _loc4_.push(vo.evolveEquipmentId);
            _loc7_ = propMessage.array.slice(2);
            Unify.displayRank(_loc7_,3,21,0,400,359);
            _loc5_ = Unify.currPlayer.equipsBag.hasItemById(vo.evolveEquipmentId);
            if(_loc5_)
            {
               evolveEquipmentId = _loc5_.entityId;
               setItemVo(_loc5_.id,4);
            }
         }
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc3_ = Unify.getFmAndFzById(_loc4_[_loc11_],_loc8_[_loc11_]);
            propMessage.propBodys[_loc11_ + 2].addFenShu(_loc3_.show,_loc3_.color);
            _loc11_++;
         }
         setItemVo(propMessage.propBodys[0].prop.ID,0);
         update();
      }
      
      private function setItemVo(param1:Number, param2:int) : void
      {
         var _loc3_:PropBody = propMessage.propBodys[param2];
         var _loc4_:ItemVo = Unify.currPlayer.equipsBag.hasItemById(_loc3_.prop.ID);
         if(_loc4_)
         {
            _loc3_.addPropByItemVo(_loc4_);
         }
      }
      
      public function get entityId() : String
      {
         var _loc1_:Number = propMessage.propBodys[0].prop.ID;
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.hasItemById(_loc1_);
         return _loc2_ ? _loc2_.entityId : null;
      }
      
      public function playEffect() : void
      {
         setData();
         update();
         var _loc1_:MovieClip = itemEquip.getMainPanel();
         _loc1_.alpha = 0;
         TweenMax.to(_loc1_,1,{"alpha":1});
      }
      
      public function getBodyItem() : ItemVo
      {
         var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments.ornament;
         if(_loc1_)
         {
            return _loc1_;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            return UserModelManager.getIns().getCurretPlayerInfo().p2.equipments.ornament;
         }
         return null;
      }
      
      public function update() : void
      {
         var _loc2_:ItemVo = null;
         var _loc1_:Number = DNDProxy.helpVo.targetEquipmentId;
         var _loc3_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().equipsBag.hasItemById(_loc1_);
         if(!_loc3_)
         {
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments.ornament;
            if(_loc2_ && _loc2_.id == _loc1_)
            {
               _loc3_ = _loc2_;
            }
            else if(UserModelManager.getIns().getCurretPlayerInfo().p2)
            {
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments.ornament;
               if(_loc2_ && _loc2_.id == _loc1_)
               {
                  _loc3_ = _loc2_;
               }
            }
         }
         if(_loc3_)
         {
            itemEquip.setData(_loc3_);
         }
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class ItemEquip extends BasicView
{
   
   private var propMessage:PropMessage;
   
   private var txtTip:TextField;
   
   public function ItemEquip(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      propMessage = this.createPropBodyMessage(276,183);
      mainPanel.addChild(propMessage);
      txtTip = this.createTextField(158,314,291,25,"center",18,16704671);
      txtTip.filters = Unify.glowFilter(0);
      this.addItem(txtTip);
   }
   
   public function setData(param1:ItemVo) : void
   {
      mainPanel.parent.addChild(mainPanel);
      mainPanel.x = 196;
      mainPanel.y = 115;
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.setPropBgVisible(false);
      _loc2_.addPropByItemVo(param1);
      this.addPropBodyEvent(propMessage);
      txtTip.text = Unify.tip(534,_loc2_.prop.Name);
   }
}
