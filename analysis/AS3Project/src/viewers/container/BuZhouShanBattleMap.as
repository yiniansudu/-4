package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.Cartoon;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class BuZhouShanBattleMap extends BattleMap
   {
      
      private static const Hp1:Number = 0.66;
      
      private static const Hp2:Number = 0.33;
      
      private static const SwordPos:Array = [new Point(192,320),new Point(448,320),new Point(672,320),new Point(896,320),new Point(556,440)];
      
      private var _monsters:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _phaseInd:int = 0;
      
      private var _currentMonsters:Vector.<MonsterEntity>;
      
      private var _backUpMonsters:Vector.<MonsterEntity>;
      
      private var _boss:MonsterEntity;
      
      public function BuZhouShanBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc5_:Array = null;
         super.onMapComplete(param1);
         var _loc3_:TMXLayer = getBgByName("fog");
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
         getBgByName("bg12").visible = false;
         getBgByName("bg13").visible = false;
         var _loc4_:TMXLayer = getBgByName("bg14");
         if(_loc4_)
         {
            _loc4_.visible = false;
         }
         var _loc2_:TMXLayer = getBgByName("bg11");
         _loc2_.visible = false;
         if(_loc2_ && this.showCartoon)
         {
            _loc5_ = this._levInfo.manhua.concat();
            _loc5_.length = 2;
            new Cartoon(_loc5_,null,showCartoon_skip,pausep,devLocal_resume);
         }
      }
      
      private function bg11OnAlapha() : void
      {
         this.stage.addEventListener("click",onC);
      }
      
      protected function onC(param1:MouseEvent) : void
      {
         var _loc5_:TMXLayer = null;
         this.stage.removeEventListener("click",onC);
         var _loc3_:TMXLayer = getBgByName("bg11");
         var _loc4_:TMXLayer = getBgByName("bg12");
         var _loc6_:TMXLayer = getBgByName("bg13");
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         if(_loc3_.visible == true)
         {
            _loc3_.visible = false;
            _loc3_.parent.removeChild(_loc3_);
            _loc2_.viewer.addChild(_loc4_);
         }
         else if(_loc4_.visible == true)
         {
            _loc4_.visible = false;
            _loc4_.parent.removeChild(_loc4_);
            if(_loc6_)
            {
               _loc6_.visible = true;
               _loc6_.alpha = 0;
               _loc2_.viewer.addChild(_loc6_);
               TweenMax.to(_loc6_,1,{
                  "alpha":1,
                  "onComplete":bg11OnAlapha
               });
            }
         }
         else if(_loc6_ && _loc6_.visible == true)
         {
            _loc6_.visible = false;
            _loc6_.parent.removeChild(_loc6_);
            this.stage.removeEventListener("click",onC);
            addEventListeners();
            _loc5_ = this.getBgByName("bg31");
            if(_loc5_)
            {
               _loc5_.visible = false;
            }
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc3_:int = 0;
         if(!_map)
         {
            return null;
         }
         if(!map.layers)
         {
            return null;
         }
         _loc3_ = 0;
         while(_loc3_ < _map.layers.length)
         {
            _loc2_ = _map.layers[_loc3_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      override public function goInNextScreen() : void
      {
         var _loc1_:Array = null;
         super.goInNextScreen();
         if(this.showCartoon)
         {
            this.showCartoon = BattleModelManager.getCartoonShow(this._levInfo.id);
            if(this.showCartoon)
            {
               _loc1_ = this._levInfo.manhua.concat();
               _loc1_.splice(1,1);
               new Cartoon(_loc1_,null,showCartoon_skip,pausep,devLocal_resume);
            }
         }
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:TMXLayer = null;
         var _loc8_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_monsters.length >= 4)
         {
            _boss = _loc8_;
            return _loc8_;
         }
         if(param3 > 0)
         {
            if(this._monsters.length > 0)
            {
               _loc8_.isReadyCanAI = false;
               _loc8_.Enabled = false;
               param1.enabled = false;
               _loc8_.bodyPosition.setxy(-2000,-2000);
            }
            else
            {
               _loc7_ = getBgByName("sword1");
               if(_loc7_)
               {
                  _loc7_.visible = false;
               }
            }
            if(_monsters.length < 4)
            {
               _monsters.push(_loc8_);
            }
            else
            {
               _boss = _loc8_;
            }
            if(this._monsters.length >= 4)
            {
               this.onAllMonsterCreateComplete();
            }
         }
         return _loc8_;
      }
      
      private function onAllMonsterCreateComplete() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < this._monsters.length)
         {
            _loc1_++;
         }
         _phaseInd = 1;
         this._currentMonsters = new Vector.<MonsterEntity>();
         this._backUpMonsters = this._monsters.concat();
         this._currentMonsters.unshift(this._backUpMonsters.shift());
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc4_:MonsterEntity = null;
         var _loc2_:Number = NaN;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         super.onEnter(param1);
         if(this._monsters)
         {
            _loc3_ = 0;
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this._monsters.length)
            {
               _loc4_ = this._monsters[_loc5_];
               if(_loc4_.Enabled == false)
               {
                  this.remove(_loc4_);
               }
               if(_loc4_.isDie)
               {
                  _loc3_++;
               }
               _loc5_++;
            }
         }
         if(_phaseInd == 1)
         {
            _loc4_ = this._currentMonsters[0];
            _loc2_ = _loc4_.userVo.hp / _loc4_.userVo.hpMax;
            if(_loc2_ <= 0.66)
            {
               this.remove(_loc4_);
               if(this._backUpMonsters.length > 0)
               {
                  this._currentMonsters.unshift(this._backUpMonsters.shift());
                  _loc4_ = this._currentMonsters[0];
                  this.add(_loc4_);
               }
               else
               {
                  _phaseInd = _phaseInd + 1;
                  this._currentMonsters.length = 0;
                  this._backUpMonsters.length = 0;
                  this._backUpMonsters = this._monsters.concat();
                  this._currentMonsters.push(this._backUpMonsters.shift());
                  this._currentMonsters.push(this._backUpMonsters.shift());
                  this.add(this._currentMonsters[0]);
                  this.add(this._currentMonsters[1]);
               }
            }
         }
         else if(_phaseInd == 2)
         {
            _loc6_ = 0;
            while(_loc6_ < this._currentMonsters.length)
            {
               _loc4_ = this._currentMonsters[_loc6_];
               _loc2_ = _loc4_.userVo.hp / _loc4_.userVo.hpMax;
               if(_loc2_ <= 0.33)
               {
                  this.remove(_loc4_);
                  this._currentMonsters.splice(_loc6_,1);
                  break;
               }
               _loc6_++;
            }
            if(this._currentMonsters.length < 2)
            {
               if(this._backUpMonsters.length > 0)
               {
                  this._currentMonsters.unshift(this._backUpMonsters.shift());
                  _loc4_ = this._currentMonsters[0];
                  this.add(_loc4_);
               }
            }
            if(this._currentMonsters.length == 0)
            {
               this._phaseInd++;
               this._currentMonsters.length = 0;
               this._backUpMonsters.length = 0;
               this._currentMonsters = this._monsters.concat();
               ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this._currentMonsters[0].userVo);
               ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this._currentMonsters[1].userVo);
               ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this._currentMonsters[2].userVo);
               ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this._currentMonsters[3].userVo);
               enable(true,this._currentMonsters[0],SwordPos[0],1);
               enable(true,this._currentMonsters[1],SwordPos[1],2);
               enable(true,this._currentMonsters[2],SwordPos[2],3);
               enable(true,this._currentMonsters[3],SwordPos[3],4);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this._currentMonsters[0].userVo);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this._currentMonsters[1].userVo);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this._currentMonsters[2].userVo);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this._currentMonsters[3].userVo);
            }
         }
      }
      
      private function remove(param1:MonsterEntity) : void
      {
         enable(false,param1,SwordPos[param1.birthId - 1],param1.birthId);
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",param1.userVo);
      }
      
      private function add(param1:MonsterEntity) : void
      {
         enable(true,param1,SwordPos[param1.birthId - 1],param1.birthId);
         ApplicationFacade.getInstance().sendNotification("nfAddBoss",param1.userVo);
      }
      
      private function enable(param1:Boolean, param2:MonsterEntity, param3:Point, param4:int) : void
      {
         param2.isReadyCanAI = param1;
         param2.Enabled = param1;
         param2.userVo.enabled = param1;
         param2.pause();
         param2.notYutuSkill4 = !param1;
         if(param2.body)
         {
            if(param1)
            {
               param2.bodyPosition.setxy(param3.x,param3.y);
            }
            else
            {
               param2.bodyPosition.setxy(-1000,-1000);
            }
         }
         var _loc5_:TMXLayer = getBgByName("sword" + param4);
         if(_loc5_)
         {
            _loc5_.visible = !param1;
         }
      }
      
      private function pausep() : void
      {
         pause();
         GameFrame.getCurrentFrame().pause();
      }
      
      private function devLocal_resume() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
      }
   }
}

