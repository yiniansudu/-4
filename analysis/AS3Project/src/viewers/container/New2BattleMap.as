package viewers.container
{
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import models.managers.UserModelManager;
   import models.vo.HorseVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.UILayer;
   import viewers.container.layers.UILayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.MonsterEntity;
   
   public class New2BattleMap extends BattleMap
   {
      
      private var _inHorseNum:int = 0;
      
      protected var mcs:Array;
      
      private var pm:int;
      
      private var newGuide1:AnimationMovieclip;
      
      private var newGuideSkill1:AnimationMovieclip;
      
      private var newGuideSkill1_1:AnimationMovieclip;
      
      private var newGuideSkill2:AnimationMovieclip;
      
      private var newGuideSkill2_1:AnimationMovieclip;
      
      protected var _boss:MonsterEntity;
      
      protected var _bossObj:Object;
      
      private var _needCreatBoss:Boolean;
      
      public function New2BattleMap()
      {
         super();
         pm = UserModelManager.getIns().getCurretPlayerInfo().pMode;
      }
      
      override public function roleEnter(param1:UserVO, param2:HorseVO, param3:Vector2D, param4:int) : void
      {
         super.roleEnter(param1,param2,param3,param4);
         checkAllInHorse();
      }
      
      private function checkAllInHorse() : void
      {
         _inHorseNum = _inHorseNum + 1;
         if(_inHorseNum == pm)
         {
            ApplicationFacade.getInstance().sendNotification("nfGoToNextScreen");
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc6_:HorseEntity = null;
         super.onMapComplete(param1);
         mcs = [];
         _loc8_ = 0;
         while(_loc8_ < _map.layers.length)
         {
            if(_map.layers[_loc8_].name == "bg18")
            {
               _loc5_ = _map.layers[_loc8_].numChildren;
               _loc7_ = 0;
               while(_loc7_ < _loc5_)
               {
                  _loc3_ = _map.layers[_loc8_].getChildAt(_loc7_) as MovieClip;
                  if(_loc3_)
                  {
                     _loc3_.gotoAndStop(1);
                     mcs.push(_loc3_);
                  }
                  _loc7_++;
               }
            }
            _loc8_++;
         }
         _loc6_ = _map.findEntityByTriggerID(1) as HorseEntity;
         _loc6_.newGuide2("newGuide2_1");
         if(pm == 2)
         {
            _loc6_ = _map.findEntityByTriggerID(2) as HorseEntity;
            _loc6_.newGuide2("newGuide2_1");
         }
         var _loc2_:UILayerMediator = ApplicationFacade.getInstance().retrieveMediator("UILayerMediator") as UILayerMediator;
         var _loc4_:UILayer = _loc2_.getViewComponent() as UILayer;
         _tipsprite = new Sprite();
         _loc4_.addChild(_tipsprite);
         createUI();
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 89)
         {
            if(newGuideSkill1 && _tipsprite.contains(newGuideSkill1))
            {
               _tipsprite.removeChild(newGuideSkill1);
            }
            newGuideSkill1 = null;
            if(newGuideSkill1_1 && _tipsprite.contains(newGuideSkill1_1))
            {
               _tipsprite.removeChild(newGuideSkill1_1);
            }
            newGuideSkill1_1 = null;
         }
         else if(param1.keyCode == 99)
         {
            if(newGuideSkill2 && _tipsprite.contains(newGuideSkill2))
            {
               _tipsprite.removeChild(newGuideSkill2);
            }
            newGuideSkill2 = null;
            if(newGuideSkill2_1 && _tipsprite.contains(newGuideSkill2_1))
            {
               _tipsprite.removeChild(newGuideSkill2_1);
            }
            newGuideSkill2_1 = null;
         }
         super.onKeyDown(param1);
      }
      
      private function createUI() : void
      {
         var _loc1_:Class = AssetManager.getIns().getClass("mission","newGuide1");
         newGuide1 = new AnimationMovieclip(_loc1_,true);
         newGuide1.mc.gotoAndStop(pm);
         _tipsprite.addChild(newGuide1);
         newGuide1.x = 940 / 2;
         newGuide1.y = 150;
      }
      
      override protected function onEnter(param1:Number) : void
      {
         super.onEnter(param1);
         if(!_boss && _bossObj)
         {
            createMonster(_bossObj.uvo,_bossObj.pos,_bossObj.birthId,_bossObj.parent);
         }
      }
      
      public function SuperCreateMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         return super.createMonster(param1,param2,param3,param4,param5);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc8_:MonsterEntity = null;
         var _loc10_:int = 0;
         var _loc7_:MonsterEntity = null;
         var _loc9_:int = 0;
         if(pm == 2)
         {
            if(_player1.position.x > param2.x && _player2.position.x > param2.x)
            {
               _loc8_ = super.createMonster(param1,param2,param3,param4,param5);
               if(param1.campId == 2)
               {
                  _loc10_ = 0;
                  while(_loc10_ < mcs.length)
                  {
                     MovieClip(mcs[_loc10_]).play();
                     _loc10_++;
                  }
                  _map.findEntityByTriggerID(3);
                  createSkillTip();
                  _boss = _loc8_;
                  _bossObj = null;
               }
               return _loc8_;
            }
            if(param1.campId == 2)
            {
               _bossObj = {
                  "uvo":param1,
                  "pos":param2,
                  "birthId":param3,
                  "parent":param4
               };
            }
            return null;
         }
         _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.campId == 2)
         {
            _loc9_ = 0;
            while(_loc9_ < mcs.length)
            {
               MovieClip(mcs[_loc9_]).play();
               _loc9_++;
            }
            _map.findEntityByTriggerID(3);
            createSkillTip();
         }
         return _loc7_;
      }
      
      protected function createSkillTip() : void
      {
         var _loc1_:Class = null;
         if(newGuide1 && _tipsprite.contains(newGuide1))
         {
            _tipsprite.removeChild(newGuide1);
         }
         newGuide1 = null;
         _loc1_ = AssetManager.getIns().getClass("mission","newGuideSKill1");
         newGuideSkill1 = new AnimationMovieclip(_loc1_,true);
         _tipsprite.addChild(newGuideSkill1);
         newGuideSkill1.x = 50;
         newGuideSkill1.y = 100;
         newGuideSkill1.mc.gotoAndStop(1);
         _loc1_ = AssetManager.getIns().getClass("mission","newGuideSKill1_1");
         newGuideSkill1_1 = new AnimationMovieclip(_loc1_,true);
         _tipsprite.addChild(newGuideSkill1_1);
         newGuideSkill1_1.x = 108;
         newGuideSkill1_1.y = 533;
         if(_player1.userVo.configVo.id != 1000300)
         {
            if(_player1.userVo.configVo.id == 1004000)
            {
               newGuideSkill1.mc.gotoAndStop(3);
            }
            else if(_player1.userVo.configVo.id == 1005000)
            {
               newGuideSkill1.mc.gotoAndStop(4);
            }
            else if(_player1.userVo.configVo.id == 1004900)
            {
               newGuideSkill1.mc.gotoAndStop(5);
            }
            else
            {
               newGuideSkill1.mc.gotoAndStop(2);
            }
         }
         if(pm == 2)
         {
            _loc1_ = AssetManager.getIns().getClass("mission","newGuideSKill2");
            newGuideSkill2 = new AnimationMovieclip(_loc1_,true);
            _tipsprite.addChild(newGuideSkill2);
            newGuideSkill2.x = 940 - 50;
            newGuideSkill2.y = 100;
            newGuideSkill2.mc.gotoAndStop(1);
            _loc1_ = AssetManager.getIns().getClass("mission","newGuideSKill2_1");
            newGuideSkill2_1 = new AnimationMovieclip(_loc1_,true);
            _tipsprite.addChild(newGuideSkill2_1);
            newGuideSkill2_1.x = 668;
            newGuideSkill2_1.y = 533;
            newGuideSkill2_1.mc.gotoAndStop(1);
            if(_player2.userVo.configVo.id != 1000300)
            {
               if(_player2.userVo.configVo.id == 1004000)
               {
                  newGuideSkill2.mc.gotoAndStop(3);
               }
               else if(_player2.userVo.configVo.id == 1005000)
               {
                  newGuideSkill2.mc.gotoAndStop(4);
               }
               else if(_player2.userVo.configVo.id == 1004900)
               {
                  newGuideSkill2.mc.gotoAndStop(5);
               }
               else
               {
                  newGuideSkill2.mc.gotoAndStop(2);
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         if(_tipsprite && _tipsprite.parent.contains(_tipsprite))
         {
            _tipsprite.parent.removeChild(_tipsprite);
         }
         _tipsprite = null;
         super.destroy();
      }
   }
}

