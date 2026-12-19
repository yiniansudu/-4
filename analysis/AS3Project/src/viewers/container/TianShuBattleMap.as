package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.TimeUtil;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.MonsterConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class TianShuBattleMap extends BattleMap
   {
      
      public static const Rat1TypeID:int = 3390;
      
      private static const Rat2TypeID:int = 3391;
      
      private static const FogTypeID:int = 3392;
      
      private static const TotalTime:int = 180;
      
      private var _birthPoints1:Vector.<Point>;
      
      private var _birthPoints2:Vector.<Point>;
      
      private var _run_tip1:AnimationMovieclip;
      
      private var _funDeadArr:Array = [];
      
      private var _totalTime:int = 180;
      
      private var _timer:Timer;
      
      private var _timeTip:MovieClip;
      
      private var _nowJf:int = 0;
      
      private var _lasetJiFeng:int = 0;
      
      private var _fogs:Vector.<MonsterEntity> = new Vector.<MonsterEntity>();
      
      private var _curTime:Number;
      
      private var _monsterNum:Object;
      
      public function TianShuBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _birthPoints1 = new Vector.<Point>();
         _birthPoints2 = new Vector.<Point>();
         _loc2_ = 0;
         while(_loc2_ < _createMonsterTriggers[0].monsterBirths.length)
         {
            if(_createMonsterTriggers[0].monsterBirths[_loc2_].y < 200)
            {
               _birthPoints2.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            }
            else
            {
               _birthPoints1.push(new Point(_createMonsterTriggers[0].monsterBirths[_loc2_].x,_createMonsterTriggers[0].monsterBirths[_loc2_].y));
            }
            _loc2_++;
         }
         GameFrame.getCurrentFrame().pause();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("ui1013"),"swf",onAssok);
      }
      
      private function onAssok(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("ass_time_jf_tip") as Class;
         _timeTip = new _loc3_();
         _timeTip.y = 10;
         _timeTip.x = 940 / 2;
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.mc_dis["m0"].gotoAndStop(1);
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(1);
         _timeTip.mc_dis["m3"].gotoAndStop(1);
         start();
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc3_:String = "shou";
         var _loc1_:Class = AssetManager.getIns().getClass(_loc3_,"fu_start_tip");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         _loc2_.viewer.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         _loc1_ = AssetManager.getIns().getClass(_loc3_,"fu_time_jf_tip");
         _timeTip = new _loc1_();
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.txt_jf.text = _nowJf.toString();
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(7);
      }
      
      protected function onTip1C(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onTip1C);
         start();
      }
      
      private function start() : void
      {
         var _loc2_:int = 0;
         GameFrame.getCurrentFrame().resume();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
         this._totalTime = 180;
         this._curTime = GameFrame.time;
         this._monsterNum = {};
         _loc2_ = 0;
         while(_loc2_ < this._levInfo.monsterID.length)
         {
            this._monsterNum[int(this._levInfo.monsterID[_loc2_])] = int(this._levInfo.monsterNum[_loc2_]);
            _loc2_++;
         }
         this._levInfo.monsterNum.concat();
         GameFrame.juggler.delayCall(createRat1,3000);
         createRat2();
         createFrog();
         _timer = new Timer(onTimer,1000,0);
         _timer.start();
      }
      
      private function onTimer() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _totalTime -= 1;
         var _loc2_:Number = (GameFrame.time - this._curTime) / 1000;
         if(_totalTime <= 0 || _loc2_ >= 180)
         {
            _timer.destroy();
            goInNextScreen();
            removeCamp2();
         }
         var _loc1_:String = TimeUtil.FormSecondToTime(_totalTime,"");
         var _loc3_:Array = _loc1_.split("");
         if(_timeTip)
         {
            _loc4_ = 0;
            while(_loc4_ < 4)
            {
               _timeTip.mc_dis["m" + _loc4_].gotoAndStop(1);
               _loc4_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _timeTip.mc_dis["m" + _loc5_].gotoAndStop(int(_loc3_[_loc5_]) + 1);
               _loc5_++;
            }
         }
      }
      
      private function removeCamp2() : void
      {
         BattleModelManager.getIns().removeCamp(2);
      }
      
      private function createRat1() : void
      {
         var _loc3_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createRat1,3000);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints1.length - 1);
         var _loc2_:int = 1;
         _loc2_ = 1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            send(3390,_birthPoints1[_loc1_[_loc3_]]);
            _loc3_++;
         }
      }
      
      private function createRat2() : void
      {
         var _loc3_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createRat2,15000);
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints1.length - 1);
         var _loc2_:int = 1;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            send(3391,_birthPoints1[_loc1_[_loc3_]]);
            _loc3_++;
         }
      }
      
      private function createFrog() : void
      {
         var _loc3_:int = 0;
         if(_totalTime <= 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(createFrog,60000);
         var _loc2_:int = 1;
         var _loc1_:Array = MathUtil.randNum(0,_birthPoints1.length - 1);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            send(3392,_birthPoints1[_loc1_[_loc3_]]);
            _loc3_++;
         }
      }
      
      private function send(param1:int, param2:Point) : void
      {
         if(this._monsterNum.hasOwnProperty(param1))
         {
            this._monsterNum[param1]--;
            if(this._monsterNum[param1] < 0)
            {
               return;
            }
         }
         var _loc4_:MonsterConfigVO = ManModelManager.getIns().getManById(param1,"monster") as MonsterConfigVO;
         if(_levInfo.level > 1)
         {
            _loc4_ = ManModelManager.getIns().getManByTypeId(param1,"monster",_levInfo.level) as MonsterConfigVO;
         }
         var _loc5_:Vector2D = new Vector2D(param2.x,param2.y);
         var _loc3_:UserVO = UserVO.buildFrom(_loc4_);
         _loc3_.type = "monster";
         _loc3_.charID = _loc4_.id;
         _loc3_.campId = 2;
         _loc3_.configVo = _loc4_.clone();
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc3_,
            "pos":_loc5_,
            "birthId":1
         });
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = null;
         if(param1.type == "monster" && param1.campId == 2)
         {
            param3 = 1;
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
            _loc7_.dieVelocity.x = _loc7_.dieVelocity.y = 0;
         }
         else
         {
            _loc7_ = super.createMonster(param1,param2,param3,param4,param5);
         }
         if(param1.configVo.id == 3392)
         {
            _fogs.push(_loc7_);
         }
         return _loc7_;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:uint = param1.keyCode;
         var _loc3_:Array = [90,57,81,107,72,55];
         if(_loc3_.indexOf(_loc2_) > -1)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:uint = param1.keyCode;
         var _loc3_:Array = [90,57,81,107,72,55];
         if(_loc3_.indexOf(_loc2_) > -1)
         {
            return;
         }
         super.onKeyUp(param1);
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
      }
      
      override public function setPetOnOff(param1:UserVO) : void
      {
      }
      
      override public function createMagicWeapon(param1:UserVO, param2:Boolean) : void
      {
      }
      
      override public function createMagicWeapon2(param1:UserVO, param2:Boolean) : void
      {
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(!_timer)
         {
            return;
         }
         super.onEnter(param1);
         if(_totalTime <= 0)
         {
            return;
         }
         for each(var _loc2_:MonsterEntity in _fogs)
         {
            if(_loc2_.isDie)
            {
               if(_player1)
               {
                  _player1.setInDu(false);
                  _player1.goToDieNoKillBySelf();
               }
               if(_player2)
               {
                  _player1.setInDu(false);
                  _player2.goToDieNoKillBySelf();
               }
               _fogs.length = 0;
               return;
            }
         }
      }
      
      protected function onAcom(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onAcom);
      }
   }
}

