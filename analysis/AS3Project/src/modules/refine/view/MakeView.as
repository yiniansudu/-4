package modules.refine.view
{
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MakeVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MakeView extends CompoundView
   {
      
      private var btnMake:McButton;
      
      private var makeVo:MakeVo;
      
      private var maskBookPropBody:PropBody;
      
      public function MakeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "refine";
         mainPanel = getMovieClip("make_panel");
         btnMake = createMcButton("btn_dz");
         this.addChild(mainPanel);
         onePageNum = 6;
         createPropMessage();
      }
      
      override public function addPropBody(param1:ItemVo) : void
      {
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:ItemVo = null;
         var _loc9_:int = 0;
         var _loc5_:Prop = null;
         var _loc3_:PropBody = null;
         var _loc4_:uint = 0;
         param1.count = 1;
         var _loc6_:PropVo = ItemVoManager.getIns().getPropVoById(param1.id);
         if(_loc6_ == null || _loc6_.propType != 19)
         {
            return;
         }
         if(propMessage.propBodys[1].prop)
         {
            return;
         }
         makeVo = ItemVoManager.getIns().getMakeVoById(_loc6_.makeId);
         _loc10_ = 0;
         while(_loc10_ < makeVo.itemIds.length)
         {
            _loc8_ = int(makeVo.itemIds[_loc10_]);
            _loc2_ = int(makeVo.nums[_loc10_]);
            _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc8_);
            _loc9_ = 0;
            if(_loc7_)
            {
               _loc9_ = _loc7_.count;
            }
            _loc5_ = new Prop(_loc8_);
            _loc3_ = propMessage.propBodys[_loc10_ + 1];
            _loc3_.addProp(_loc5_,5,5);
            _loc3_.visible = true;
            _loc4_ = uint(_loc9_ >= _loc2_ ? 16777215 : 16711680);
            _loc3_.addFenShu(_loc9_ + "/" + _loc2_,_loc4_);
            _loc10_++;
         }
         mainPanel.txt_lh.text = makeVo.consumeSpirit + "";
         propMessage.propBodys[1].prop.itemVo = param1;
         _loc5_ = new Prop(makeVo.targetId);
         _loc3_ = propMessage.propBodys[0];
         _loc3_.visible = true;
         _loc3_.addProp(_loc5_,5,5);
         maskBookPropBody = propMessage.propBodys[1];
         this.newDispatchEvent("DELETE_BAG_PROP");
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "click" && _loc2_.prop.itemVo)
         {
            if(hasMaskBook)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
               devLocal_removeAllProp();
               mainPanel.txt_lh.text = "";
               TipsManager.getIns().removeTips();
            }
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"backpack");
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(makeVo)
         {
            if(makeVo.consumeSpirit > UserModelManager.getIns().getCurretPlayerInfo().spirit)
            {
               CreateComponent.createAutoWarnBar("灵魂不足");
               return;
            }
            if(checkPropNum)
            {
               _loc2_ = {"makeId":makeVo.id};
               this.newDispatchEvent("CLICK_MAKE",_loc2_);
            }
            else
            {
               CreateComponent.createAutoWarnBar("材料不足");
            }
         }
      }
      
      public function get checkPropNum() : Boolean
      {
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc2_:Boolean = false;
         if(makeVo)
         {
            _loc2_ = true;
            _loc5_ = 2;
            while(_loc5_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc5_];
               if(_loc1_.prop)
               {
                  _loc3_ = _loc1_.getNumTxtString();
                  _loc4_ = _loc3_.split("/");
                  if(int(_loc4_[0]) < int(_loc4_[1]))
                  {
                     _loc2_ = false;
                     break;
                  }
               }
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      public function get hasMaskBook() : Boolean
      {
         if(maskBookPropBody)
         {
            return maskBookPropBody.prop && maskBookPropBody.getNumTxtString() != "0/1";
         }
         return false;
      }
      
      public function updatePropNum() : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:uint = 0;
         if(makeVo)
         {
            _loc7_ = 0;
            while(_loc7_ < makeVo.itemIds.length)
            {
               _loc5_ = int(makeVo.itemIds[_loc7_]);
               _loc1_ = int(makeVo.nums[_loc7_]);
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc5_);
               _loc6_ = 0;
               if(_loc4_)
               {
                  _loc6_ = _loc4_.count;
               }
               _loc2_ = propMessage.propBodys[_loc7_ + 1];
               _loc3_ = uint(_loc6_ >= _loc1_ ? 16777215 : 16711680);
               _loc2_.addFenShu(_loc6_ + "/" + _loc1_,_loc3_);
               if(_loc6_ + "/" + _loc1_ == "0/1")
               {
                  clearPropBody(true);
               }
               _loc7_++;
            }
         }
      }
      
      override public function clearPropBody(param1:Boolean = false) : void
      {
         var _loc2_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = propMessage.propBodys[1];
            if(hasMaskBook)
            {
               this.newDispatchEvent("CLICK_NO_BAG_PROPBODY",_loc2_.prop.itemVo.clone);
            }
            devLocal_removeAllProp(param1);
         }
         mainPanel.txt_lh.text = "";
      }
      
      private function devLocal_removeAllProp(param1:Boolean = false) : void
      {
         var propBody:PropBody;
         var isDelayRemove:Boolean = param1;
         var i:int = 0;
         while(i < onePageNum)
         {
            propBody = propMessage.propBodys[i];
            if(isDelayRemove == true)
            {
               if(comPropBody != propBody)
               {
                  removePropBody(propBody);
               }
               else
               {
                  setTimeout((function():*
                  {
                     var delay:Function;
                     return delay = function():void
                     {
                        removePropBody(comPropBody);
                     };
                  })(),1500);
               }
            }
            else
            {
               removePropBody(propBody);
            }
            i = i + 1;
         }
         i = 4;
         while(i <= 5)
         {
            mainPanel["prop_" + i].visible = false;
            mainPanel["cailiao_" + i].visible = false;
            i = i + 1;
         }
      }
   }
}

