package modules.petEquipDrop
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.RecordNewManager;
   import models.vo.pet.PetEquipDropVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PetEquipDropModule extends BasicModule
   {
      
      protected var propMessage:PropMessage;
      
      protected var txt1:TextField;
      
      protected var txt2:TextField;
      
      protected var txtNum:TextField;
      
      public var vo:PetEquipDropVo;
      
      protected var btnFight0:McMoreButton;
      
      protected var tips:Object = {};
      
      protected var boss:MovieClip;
      
      protected var bossIcon:IconLoad;
      
      protected var layoutListItems:Array = [];
      
      protected var fightData:Object;
      
      public function PetEquipDropModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconLoad = null;
         mainPanel = addMovieClip("main_panel");
         super.render();
         propMessage = this.createPropBodyMessage(335,504,1);
         txt1 = this.createTextField(386,443,219,23,"center",15,16766797,true);
         txt2 = this.createTextField(386,469,219,23,"center",15,16766797,true);
         txtNum = this.createTextField(408,546,163,20,"center",15,16766797,true);
         btnFight0 = createMcMoreButton("btnFight_0",mainPanel);
         boss = this.getMc("boss");
         boss.removeChildren();
         bossIcon = new IconLoad();
         boss.addChild(bossIcon);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new IconLoad();
            _loc1_.scaleX = _loc1_.scaleY = 0.75;
            this.getMc("pet_" + _loc2_).addChild(_loc1_);
            layoutListItems.push(_loc1_);
            _loc2_++;
         }
         this.createPetLayout();
         updateLevel(1);
         setTimeout(createButtonTime,200);
      }
      
      protected function createButtonTime() : void
      {
         if(Unify.isWeek567)
         {
            CreateComponent.createMcButtonTime(10,530,this,Unify.openTimeBoat);
         }
      }
      
      protected function updateProp() : void
      {
         this.removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(vo.itemId,0));
         this.addPropBodyEvent(propMessage);
      }
      
      public function updateLevel(param1:int) : void
      {
         vo = Unify.vo(param1,"PetEquipDrop.xml");
         updateProp();
         tips = {
            "t1":vo.tip1,
            "t2":vo.tip2,
            "t3":vo.tip3,
            "t4":vo.tip4,
            "t5":vo.tip5,
            "t6":vo.tip6
         };
         txt1.text = Unify.getReplaces(tips.t1,[vo.onePower]);
         txt2.text = Unify.getReplaces(tips.t2,[vo.allPower]);
         bossIcon.load(bossIcon.getIconUrlByType("bossHeadIcon",vo.icon));
         updateBtn();
      }
      
      public function updateBtn() : void
      {
         txtNum.text = Unify.getReplaces(tips.t3,[vo.remainNum]);
         btnFight0.currentPage = vo.remainNum == 0 ? 1 : 0;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         this.newDispatchEvent("change",{"id":vo.dungeonId});
      }
      
      private function removeLayoutItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconLoad = null;
         _loc2_ = 0;
         while(_loc2_ < layoutListItems.length)
         {
            _loc1_ = layoutListItems[_loc2_];
            _loc1_.removeIcon();
            _loc1_.parent.visible = false;
            _loc2_++;
         }
      }
      
      public function createPetLayout() : void
      {
         var _loc6_:int = 0;
         var _loc1_:Object = null;
         var _loc4_:IconLoad = null;
         removeLayoutItem();
         var _loc2_:Array = RecordNewManager.getIns().petKongsanggu;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc1_ = PetPkModelManager.getIns().getPetDataByEid(_loc2_[_loc6_]);
            if(_loc1_)
            {
               _loc4_ = layoutListItems[_loc6_];
               _loc4_.parent.visible = true;
               _loc4_.load(_loc4_.getIconUrlByType("petHeadIcon",_loc1_.petHeadIcon));
               _loc5_ += _loc1_.fight;
               _loc3_ = Math.max(_loc3_,_loc1_.fight);
            }
            _loc6_++;
         }
         fightData = {
            "allFight":_loc5_,
            "maxFight":_loc3_
         };
      }
      
      public function get canFight() : Boolean
      {
         if(fightData.allFight == 0)
         {
            this.alert(0,tips.t5);
            return false;
         }
         if(fightData.allFight < vo.allPower && fightData.maxFight < vo.onePower)
         {
            this.alert(0,tips.t6);
            return false;
         }
         return true;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

