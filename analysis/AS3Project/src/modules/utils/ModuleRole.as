package modules.utils
{
   import com.game.engine.character.ActionState;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import viewers.entitys.man.RoleDisplay;
   
   public class ModuleRole extends BasicView
   {
      
      protected var roleDisplay:RoleDisplay;
      
      private var playVo:PlayerInfoVO;
      
      private var uvo:UserVO;
      
      private var isNude:Boolean;
      
      private var _tempEquip:Equipment;
      
      protected var status:String;
      
      public function ModuleRole(param1:Boolean = true)
      {
         super();
         this.isNude = param1;
         this.createRole();
      }
      
      protected function removeRole() : void
      {
         if(roleDisplay)
         {
            if(roleDisplay.display && this.contains(roleDisplay.display))
            {
               this.removeChild(roleDisplay.display);
            }
            roleDisplay.destory();
            roleDisplay = null;
         }
      }
      
      protected function createRole() : void
      {
         removeRole();
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         updateRole(playVo.currentUserVo);
         roleDisplay.reWing();
      }
      
      public function updateRole(param1:UserVO) : void
      {
         this.removeRole();
         var _loc2_:Object = param1.cloneToObject();
         uvo = new UserVO();
         if(this.isNude)
         {
            _loc2_.equipments = {};
         }
         uvo.buildFromObject(_loc2_);
         this.initWardRobe(param1);
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(uvo.charID,uvo);
         this.addChild(roleDisplay.display);
      }
      
      public function initWardRobe(param1:UserVO) : void
      {
         uvo.equipments = new Equipment();
         uvo.equipments.buildFromObject({});
         uvo.equipments.setWardRobe(param1.equipments.wardRobe);
         uvo.equipments.setWardRobeTwo(param1.equipments.wardRobeTwo);
         _tempEquip = uvo.equipments;
      }
      
      public function updateRole2(param1:UserVO) : void
      {
         this.removeRole();
         var _loc2_:Object = param1.cloneToObject();
         uvo = new UserVO();
         uvo.buildFromObject(_loc2_);
         uvo.equipments = new Equipment();
         uvo.equipments.setUserVo(uvo);
         uvo.equipments.setItemVos(param1.equipments.itemVos);
         uvo.equipments.setWardRobe(param1.equipments.wardRobe);
         uvo.equipments.setWardRobeTwo(param1.equipments.wardRobeTwo);
         _tempEquip = uvo.equipments;
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(uvo.charID,uvo);
         this.addChild(roleDisplay.display);
      }
      
      public function updateTempRole() : void
      {
         this.removeRole();
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(uvo.charID,uvo);
         this.addChild(roleDisplay.display);
      }
      
      public function addFashion(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ItemVo = null;
         uvo.equipments.setWardRobe([-1,-1,-1]);
         uvo.equipments.setWardRobeTwo([-1,-1,-1]);
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = int(param1[_loc4_]);
            _loc3_ = new ItemVo(_loc2_,0);
            _loc3_.itemType = "fashion";
            uvo.equipments.addItem(_loc3_);
            _loc4_++;
         }
         this.updateTempRole();
      }
      
      public function get tempEquip() : Equipment
      {
         return _tempEquip;
      }
      
      public function jumpUp() : void
      {
         this.update(6);
      }
      
      public function jumpDown() : void
      {
         this.update(8);
      }
      
      public function get isJumpDown() : Boolean
      {
         return status == ActionState.getName(8);
      }
      
      public function idle() : void
      {
         this.update(1);
      }
      
      public function walk() : void
      {
         this.update(2);
      }
      
      public function run() : void
      {
         this.update(3);
      }
      
      public function die() : void
      {
         this.update(100);
      }
      
      public function get userVo() : UserVO
      {
         return uvo;
      }
      
      private function update(param1:int) : void
      {
         var _loc2_:String = ActionState.getName(param1);
         if(status != _loc2_)
         {
            status = _loc2_;
            if(roleDisplay)
            {
               roleDisplay.ToPlay(status);
            }
         }
      }
      
      override public function dispose() : void
      {
         if(roleDisplay)
         {
            this.removeRole();
         }
         super.dispose();
      }
   }
}

