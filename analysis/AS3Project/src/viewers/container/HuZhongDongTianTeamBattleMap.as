package viewers.container
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Shape;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.component.CreateMonsterTrigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BattleItemEntity;
   
   public class HuZhongDongTianTeamBattleMap extends TeamBattleMap
   {
      
      private var _monsterTrigger:CreateMonsterTrigger;
      
      private var _boss:MonsterEntity;
      
      private var _bg31:TMXLayer;
      
      private var _bg30:TMXLayer;
      
      private var _bg10:TMXLayer;
      
      private var _bg11:TMXLayer;
      
      private var _bg19E:TMXLayer;
      
      private var _bg19H:TMXLayer;
      
      private var _bg12:TMXLayer;
      
      private var _zuiMonsters:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _space2:Boolean;
      
      private var _space1Ground:Body;
      
      private var _space2Ground:Body;
      
      private var _zuiDeadNum:int = 0;
      
      public function HuZhongDongTianTeamBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:TMXLayer = null;
         super.onMapComplete(param1);
         _loc4_ = 0;
         while(_loc4_ < _map.layers.length)
         {
            _loc3_ = _map.layers[_loc4_];
            if(_loc3_ && _loc3_.name == "bg31")
            {
               _loc3_.visible = false;
               _bg31 = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg30")
            {
               _bg30 = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg10")
            {
               _bg10 = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg11")
            {
               _bg11 = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg12")
            {
               _bg12 = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg19E")
            {
               _bg19E = _loc3_;
            }
            else if(_loc3_ && _loc3_.name == "bg19H")
            {
               _bg19H = _loc3_;
            }
            _loc4_++;
         }
         for each(var _loc2_:CreateMonsterTrigger in _createMonsterTriggers)
         {
            if(_loc2_.properties.properties.hasOwnProperty("deletedAtTriggerAfter"))
            {
               _monsterTrigger = _loc2_;
            }
         }
         createSpace1FuTai();
      }
      
      private function createSpace1FuTai() : void
      {
         var _loc1_:Rectangle = new Rectangle(590,457,218,30);
         _space1Ground = Physics.Ins.createBox(_loc1_);
         _space1Ground.type = BodyType.STATIC;
         _space1Ground.cbTypes.add(CBTypes.floorCbType);
         var _loc3_:BodyUserData = new BodyUserData();
         _loc3_.group = "floor";
         var _loc2_:Shape = _space1Ground.shapes.at(0);
         _loc2_.filter.collisionGroup = 256;
         _loc2_.filter.fluidGroup = 256;
         _space1Ground.userData.data = _loc3_;
      }
      
      private function removeSpace1FuTai() : void
      {
         if(_space1Ground)
         {
            _space1Ground.space.bodies.remove(_space1Ground);
            _space1Ground = null;
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_loc7_ && param1.boss == 1)
         {
            _boss = _loc7_;
         }
         if(param3 == 17 && param1.campId == 2)
         {
            _zuiMonsters.push(_loc7_);
         }
         return _loc7_;
      }
      
      override public function setCameraToNext(param1:Object) : void
      {
         _space2 = true;
         _zuiDeadNum = 0;
         _boss.SetEnabled(false);
         _boss.display.visible = false;
         _bg30.visible = false;
         _bg31.visible = true;
         _bg10.visible = false;
         _bg11.visible = false;
         _bg12.visible = false;
         if(_bg19E)
         {
            _bg19E.visible = false;
         }
         if(_bg19H)
         {
            _bg19H.visible = false;
         }
         var _loc2_:Rectangle = new Rectangle(600,641,2000,38);
         _space2Ground = Physics.Ins.createBox(_loc2_);
         _space2Ground.type = BodyType.STATIC;
         _space2Ground.cbTypes.add(CBTypes.groundType);
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.group = "ground";
         var _loc4_:Shape = _space2Ground.shapes.at(0);
         _loc4_.filter.collisionGroup = 2048;
         _loc4_.filter.fluidGroup = 2048;
         _space2Ground.userData.data = _loc5_;
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.isXuWu = true;
            UserModelManager.getIns().playerUserVo1.children.isXuWu = true;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.isXuWu = true;
            UserModelManager.getIns().playerUserVo2.children.isXuWu = true;
         }
         _monsterTrigger.monsterBirths[0].createAfterPoint = 0;
         _monsterTrigger.monsterBirths[0].created = false;
         _monsterTrigger.monsterBirths[0].total = _monsterTrigger.monsterBirths[0].total1;
         ApplicationFacade.getInstance().sendNotification("createMonsterTrigger",_monsterTrigger);
         var _loc6_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         for each(var _loc3_:Entity in _loc6_)
         {
            if(_loc3_ is BattleItemEntity)
            {
               _loc3_.SetEnabled(false);
               _loc3_.display.visible = false;
            }
         }
         removeSpace1FuTai();
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_space2)
         {
            _loc2_ = 0;
            while(_loc2_ < _zuiMonsters.length)
            {
               if(_zuiMonsters[_loc2_] && _zuiMonsters[_loc2_].isDie)
               {
                  _zuiDeadNum = _zuiDeadNum + 1;
                  _zuiMonsters.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
            if(_zuiDeadNum == 4)
            {
               _zuiDeadNum = 0;
               toSpace1();
            }
         }
         super.onEnter(param1);
      }
      
      private function toSpace1() : void
      {
         _space2 = false;
         _boss.SetEnabled(true);
         _boss.display.visible = true;
         _bg30.visible = true;
         _bg31.visible = false;
         _bg10.visible = true;
         _bg11.visible = true;
         _bg12.visible = true;
         if(_bg19E)
         {
            _bg19E.visible = true;
         }
         if(_bg19H)
         {
            _bg19H.visible = true;
         }
         if(_space2Ground)
         {
            _space2Ground.space.bodies.remove(_space2Ground);
            _space2Ground = null;
         }
         var _loc2_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         for each(var _loc1_:Entity in _loc2_)
         {
            if(_loc1_ is BattleItemEntity)
            {
               _loc1_.SetEnabled(true);
               _loc1_.display.visible = true;
            }
         }
         createSpace1FuTai();
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.isXuWu = false;
            UserModelManager.getIns().playerUserVo1.children.isXuWu = false;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.isXuWu = false;
            UserModelManager.getIns().playerUserVo2.children.isXuWu = false;
         }
      }
   }
}

