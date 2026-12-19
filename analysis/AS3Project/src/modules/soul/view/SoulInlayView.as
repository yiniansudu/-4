package modules.soul.view
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.vo.module.SoulBeadVo;
   import models.vo.players.ItemVo;
   import modules.soul.model.SoulModelManager;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class SoulInlayView extends SoulBasicView
   {
      
      public function SoulInlayView()
      {
         super();
      }
      
      override protected function setModuleNameComplete() : void
      {
         mainPanel = addMovieClip("inlayPanel");
         this.createProp();
         this.createTitleText(247,528,117,"",446,"center",16,0);
      }
      
      protected function createProp() : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:Point = new Point(284,353);
         propMessage = this.createPropBodyMessage(_loc2_.x,_loc2_.y,4,1,0,70);
         var _loc1_:Array = [];
         var _loc4_:Array = ["魂器","魂石","莲珠","莲珠"];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc3_.addEquipName(_loc4_[_loc6_]);
            if(_loc6_ >= 1)
            {
               _loc1_.push(_loc3_);
            }
            _loc6_++;
         }
         LayoutManager.displayCircle(_loc1_,0,0,100,2 * 3.141592653589793,3.141592653589793 / 2);
         var _loc5_:MovieClip = mainPanel["propBg"];
         _loc5_.y = -12;
         _loc5_.x = -12;
         _loc3_ = propMessage.propBodys[1];
         _loc3_.addChildAt(_loc5_,0);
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
      
      override protected function initCurrPropBody(param1:ItemVo) : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         super.initCurrPropBody(param1);
         if(currPropBody && currPropBody.prop)
         {
            _loc4_ = Unify.vo(param1.id,"Soul.xml").pos.split(";");
            _loc3_ = 1;
            while(_loc3_ < propMessage.propBodys.length)
            {
               _loc2_ = propMessage.propBodys[_loc3_];
               this.removeProp(_loc2_);
               _loc2_.data = _loc4_[_loc3_ - 1];
               _loc3_++;
            }
         }
         this.update();
      }
      
      override protected function addSoulBead(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:Object = null;
         if(this.currItemVo)
         {
            _loc3_ = 0;
            _loc5_ = 1;
            while(_loc5_ < propMessage.propBodys.length)
            {
               _loc2_ = propMessage.propBodys[_loc5_];
               if(!_loc2_.prop)
               {
                  _loc4_ = this.param;
                  _loc4_["beadId"] = param1.id;
                  if(this.currItemVo.data && SoulModelManager.getIns().checkSameStone(param1.id,936))
                  {
                     this.newDispatchEvent("add",_loc4_);
                     LocalHold.showMsg("【*】触发原始魂石镶嵌代码ing:" + param1.id);
                     break;
                  }
                  if(!this.currItemVo.data)
                  {
                     this.newDispatchEvent("add",_loc4_);
                  }
                  break;
               }
               _loc3_++;
               _loc5_++;
            }
            if(_loc3_ == 3)
            {
               this.alert(0,"魂器镶嵌满了!");
            }
         }
      }
      
      override public function update() : void
      {
         var _loc3_:ItemVo = null;
         var _loc1_:Number = NaN;
         var _loc6_:SoulBeadVo = null;
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         if(currPropBody && currPropBody.prop)
         {
            _loc3_ = currPropBody.prop.itemVo;
            for(var _loc4_ in _loc3_.soulBeads)
            {
               _loc1_ = Number(_loc3_.soulBeads[_loc4_]);
               _loc6_ = Unify.vo(_loc1_,"SoulBead.xml");
               _loc5_ = 1;
               while(_loc5_ < propMessage.propBodys.length)
               {
                  _loc2_ = propMessage.propBodys[_loc5_];
                  if(_loc2_.data == _loc4_)
                  {
                     addProp(_loc2_,new ItemVo(_loc1_,1));
                     break;
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      protected function addProp(param1:PropBody, param2:ItemVo) : void
      {
         param1.icon.visible = false;
         param1.addPropByItemVo(param2);
         this.addPropEvent(param1);
      }
      
      protected function removeProp(param1:PropBody) : void
      {
         this.removePropEvent(param1);
         param1.removeProp();
         param1.icon.visible = true;
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            if(_loc2_ != propMessage.propBodys[0])
            {
               _loc3_ = this.param;
               _loc3_["pos"] = _loc2_.data;
               this.newDispatchEvent("remove",_loc3_);
            }
         }
      }
      
      public function updateSoul(param1:Object) : void
      {
         this.currItemVo.buildFromObject(param1);
         this.initCurrPropBody(this.currItemVo);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

