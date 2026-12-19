package modules.pet.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.horse.view.HorseEquipView;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class PetEquipView extends HorseEquipView
   {
      
      public function PetEquipView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "pet";
         mainPanel = getMovieClip("equip_panel");
         createPropMessage(488,345);
         createPlayerPropMessage();
         createNumPageBar(640,470);
      }
      
      override public function updateDown() : void
      {
         update();
         var _loc1_:int = numPagebar ? numPagebar.tabbarIndex : 0;
         createNumPageBar(640,470);
         if(numPagebar)
         {
            numPagebar.tabbarIndex = _loc1_;
         }
      }
      
      override protected function updateItemVo() : void
      {
         itemVos = PetModelManager.getIns().getPetEquip();
      }
      
      override public function changeEquip() : void
      {
         removePlayerPropAll();
         refreshEquip(PetModelManager.getIns().currentPet.petEquipVo.itemVos);
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc3_:Prop = null;
         var _loc2_:String = null;
         var _loc5_:String = null;
         clickPropBody = param1.currentTarget as PropBody;
         var _loc4_:PetInfoVo = PetModelManager.getIns().currentPet;
         if(param1.type == "click")
         {
            _loc3_ = clickPropBody.prop;
            _loc2_ = _loc4_.petItemVo.entityId;
            _loc5_ = ItemVoManager.getIns().getPropPart(_loc3_.itemVo.id);
            if(clickPropBody.name == "up")
            {
               this.newDispatchEvent("GET_OUT",{
                  "pEntityId":_loc2_,
                  "part":_loc5_
               });
            }
            else
            {
               param = {
                  "pEntityId":_loc2_,
                  "eEntityId":_loc3_.itemVo.entityId
               };
               MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop);
               MenuManager.getIns().backFunction = menuBackFunction;
            }
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
         }
      }
      
      override protected function menuBackFunction(param1:String) : void
      {
         var data:Object;
         var quality:int;
         var type:int;
         var pName:String;
         var isWarn:Boolean;
         var paramObj:Object;
         var warnBar:WarnBar;
         var str:String = param1;
         var prop:Prop = clickPropBody.prop;
         if(str == "1")
         {
            this.newDispatchEvent("PUT_ON",param);
         }
         else if(str == "2")
         {
            quality = ItemVoManager.getIns().getPropQuality(prop.ID);
            type = ItemVoManager.getIns().getPropClass(prop.ID);
            pName = ItemVoManager.getIns().getPropName(prop.ID);
            paramObj = {
               "entityId":param.eEntityId,
               "num":1,
               "bagType":0,
               "itemId":prop.ID
            };
            if(quality >= 3)
            {
               isWarn = true;
            }
            paramObj.isWarn = isWarn;
            if(isWarn == true)
            {
               warnBar = CreateComponent.createWarnBar("你确定要出售" + pName + "吗?");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     newDispatchEvent("SELL_OUT",paramObj);
                  };
               })());
               return;
            }
            this.newDispatchEvent("SELL_OUT",paramObj);
         }
      }
      
      override protected function refreshEquip(param1:Vector.<ItemVo>) : void
      {
         var _loc2_:PropBody = null;
         for each(var _loc3_:ItemVo in param1)
         {
            if(_loc3_ != null)
            {
               switch(ItemVoManager.getIns().getPropPart(_loc3_.id))
               {
                  case "armet":
                     _loc2_ = playerPropMessage.propBodys[0];
                     break;
                  case "armour":
                     _loc2_ = playerPropMessage.propBodys[1];
                     break;
                  case "glove":
                     _loc2_ = playerPropMessage.propBodys[2];
                     break;
                  case "caliga":
                     _loc2_ = playerPropMessage.propBodys[3];
               }
               addEquip(_loc2_,_loc3_);
            }
         }
      }
      
      override protected function onRefineHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            this.newDispatchEvent("OPEN_PET_EQU_REFINE",_loc2_.data);
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white("点击强化宠物装备"),_loc2_.buttonmc);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

