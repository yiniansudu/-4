package modules.petPk
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import modules.ModuleBasic;
   import modules.pet.model.PetModelManager;
   import modules.petPk.model.PetPkModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PetPkModule extends ModuleBasic
   {
      
      private var mcTabbar:McTabBar;
      
      private var txt_djjjjc:TextField;
      
      private var txt_pm:TextField;
      
      private var txt_nc:TextField;
      
      private var txt_petName:TextField;
      
      private var txt_zg:TextField;
      
      private var txt_zdl:TextField;
      
      private var txt_gx:TextField;
      
      private var txt_jf:TextField;
      
      private var txt_dqls:TextField;
      
      private var txt_zgls:TextField;
      
      private var exploitPoint:int;
      
      public function PetPkModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "petPk";
         mainContent = getMovieClip("main_panel");
         mcTabbar = getMcTabBar(["btn_jjc","btn_phb","btn_bm"],mainContent);
         createText();
      }
      
      private function createText() : void
      {
         txt_djjjjc = CreateComponent.createTextField(393,64.7,153,29.8,"center",22,16750848,true);
         mainContent.addChild(txt_djjjjc);
         txt_pm = CreateComponent.createTextField(86,150,150,27.45,"left",20,0,false);
         mainContent.addChild(txt_pm);
         txt_nc = CreateComponent.createTextField(86,182,150,27.45,"left",20,0,false);
         mainContent.addChild(txt_nc);
         txt_petName = CreateComponent.createTextMultiline(86,212,150,90,"left",20,0,false);
         mainContent.addChild(txt_petName);
         txt_zg = CreateComponent.createTextField(86,288,150,27.45,"left",20,0,false);
         mainContent.addChild(txt_zg);
         txt_zdl = CreateComponent.createTextField(103,319,74,27.45,"left",20,0,false);
         mainContent.addChild(txt_zdl);
         txt_gx = CreateComponent.createTextField(86,348,150,27.45,"left",20,0,false);
         mainContent.addChild(txt_gx);
         txt_jf = CreateComponent.createTextField(122,378,150,27.45,"left",20,0,false);
         mainContent.addChild(txt_jf);
         txt_dqls = CreateComponent.createTextField(122,409,113.95,27.45,"left",20,0,false);
         mainContent.addChild(txt_dqls);
         txt_zgls = CreateComponent.createTextField(122,438,113.95,27.45,"left",20,0,false);
         mainContent.addChild(txt_zgls);
      }
      
      public function show(param1:Object) : void
      {
         var _loc2_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc5_:int = _loc2_.p1.charID;
         var _loc3_:int = -1;
         if(_loc2_.p2)
         {
            _loc3_ = _loc2_.p2.charID;
         }
         txt_djjjjc.text = "第" + param1.curInfo.currentArenaNum + "届竞技场";
         txt_pm.text = param1.curInfo.rank == 0 ? "未报名" : param1.curInfo.rank;
         if(_loc2_.p1.name.length > 7)
         {
            mainContent.removeChild(txt_nc);
            txt_nc = null;
            txt_nc = CreateComponent.createTextField(86,184,150,27.45,"left",16,0,false);
            mainContent.addChild(txt_nc);
         }
         exploitPoint = param1.curInfo.exploitPoint;
         var _loc4_:Array = param1.curInfo.petList;
         txt_nc.text = _loc2_.p1.name;
         txt_petName.text = getPetName(_loc4_);
         txt_zg.text = String(getTotalFightAndExploit(exploitPoint,_loc4_));
         txt_zdl.text = String(getTotalFightAndExploit(0,_loc4_));
         txt_gx.text = param1.curInfo.exploitPoint;
         txt_dqls.text = param1.curInfo.winNum;
         txt_zgls.text = param1.curInfo.heightWinNum;
         updateBtn();
         updateMoney();
      }
      
      private function getPetName(param1:Array) : String
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:String = "";
         var _loc5_:Array = PetModelManager.getIns().getPetPkArray();
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               if(_loc5_[_loc4_].entityId == param1[_loc3_].eId)
               {
                  _loc2_ += _loc5_[_loc4_].name + "\n";
               }
               _loc3_++;
            }
            _loc4_++;
         }
         if(_loc2_ == "")
         {
            _loc2_ += "无\n无\n无";
         }
         return _loc2_;
      }
      
      private function getTotalFightAndExploit(param1:int, param2:Array) : int
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Array = PetModelManager.getIns().getPetPkArray();
         var _loc3_:Array = PetPkModelManager.getIns().entityIds;
         var _loc6_:String = "";
         if(param2.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc8_.length)
            {
               _loc5_ = 0;
               while(_loc5_ < param2.length)
               {
                  if(_loc8_[_loc7_].entityId == param2[_loc5_].eId)
                  {
                     _loc4_ += _loc8_[_loc7_].fight;
                  }
                  _loc5_++;
               }
               _loc7_++;
            }
         }
         else if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc8_.length)
               {
                  if(_loc8_[_loc7_].entityId == _loc3_[_loc5_])
                  {
                     _loc4_ += _loc8_[_loc7_].fight;
                     _loc6_ += _loc8_[_loc7_].name + "\n";
                  }
                  _loc7_++;
               }
               _loc5_++;
            }
         }
         if(_loc6_ != "")
         {
            updateName(_loc6_);
         }
         return _loc4_ + param1;
      }
      
      public function updateName(param1:String) : void
      {
         txt_petName.text = param1;
      }
      
      public function updateFight() : void
      {
         txt_zg.text = String(getTotalFightAndExploit(exploitPoint,[]));
         txt_zdl.text = String(getTotalFightAndExploit(0,[]));
      }
      
      public function updateBtn() : void
      {
         if(PetPkModelManager.getIns().userArenaInfo.isReward == 2)
         {
            imageIsGray(getBtn("btn_sjjl"),true);
            getBtn("btn_sjjl").mouseEnabled = false;
         }
         else
         {
            imageIsGray(getBtn("btn_sjjl"),false);
            getBtn("btn_sjjl").mouseEnabled = true;
         }
      }
      
      public function updateMoney() : void
      {
         var _loc1_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         txt_jf.text = String(_loc1_.petArenaCoin);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcTabbar)
         {
            this.backFunction(mcTabbar.tabbarIndex);
         }
      }
      
      public function showMain() : void
      {
         this.addChild(mainContent);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

