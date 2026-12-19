package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3632 extends MonsterEntity
   {
      
      private var _mcs:Array = [];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var mc_effect4_2Class:Class;
      
      private var mc_effect4_2_mcPos:Array = [new Point(0,-40),new Point(576,-40),new Point(314,-40),new Point(600,-40),new Point(782,-40),new Point(1080,-40)];
      
      private var _effect4_2s:Vector.<SkillEntity> = new Vector.<SkillEntity>();
      
      public function E3632()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc3_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc4_:Point = null;
         var _loc7_:int = 0;
         var _loc6_:MovieClip = null;
         super.advanceTime(param1);
         _loc5_ = 0;
         while(_loc5_ < _mcs.length)
         {
            _loc3_ = _mcs[_loc5_];
            _loc3_.gotoAndStop(_loc3_.currentFrame + 1);
            _loc5_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _effect4_2s.length)
         {
            _loc2_ = _effect4_2s[_loc9_];
            _loc3_ = _mcs[_loc9_];
            if(_loc2_ && _loc2_.deleted == false && _loc2_.isDie == false)
            {
               _loc4_ = _loc3_.mc.localToGlobal(new Point());
               _loc4_ = BattleMap.Ins.globalToLocal(_loc4_);
               _loc2_.body.position = new Vec2(_loc4_.x,_loc4_.y);
            }
            _loc9_++;
         }
         var _loc8_:Boolean = true;
         if(_mcs.length < 5)
         {
            _loc8_ = false;
         }
         _loc7_ = 0;
         while(_loc7_ < _mcs.length)
         {
            _loc6_ = _mcs[_loc7_];
            if(_loc6_ && _loc6_.currentFrame < _loc6_.totalFrames)
            {
               _loc8_ = false;
               break;
            }
            if(_loc6_)
            {
            }
            _loc7_++;
         }
         if(_loc8_ && _effect4_2s.length == 5)
         {
            _loc9_ = 0;
            while(_loc9_ < _effect4_2s.length)
            {
               _loc2_ = _effect4_2s[_loc9_];
               if(_loc2_ && _loc2_.deleted == false && _loc2_.isDie == false)
               {
                  _loc2_.destory();
               }
               _loc9_++;
            }
            _effect4_2s.length = 0;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!this._skillConfigVo4)
         {
            this._skillConfigVo4 = this.skillConfigVo;
            this._skillConfigVo4.assetLink = null;
            this._skillConfigVo4;
         }
         _effect4_2s.length = 0;
         GameFrame.juggler.delayCall(this.createMcEffect4_1,231,0);
         GameFrame.juggler.delayCall(this.createMcEffect4_1,330,1);
         GameFrame.juggler.delayCall(this.createMcEffect4_1,462,2);
         GameFrame.juggler.delayCall(this.createMcEffect4_1,627,3);
         GameFrame.juggler.delayCall(this.createMcEffect4_1,825,4);
         GameFrame.juggler.delayCall(this.createMcEffect4_1,1056,5);
      }
      
      private function createMcEffect4_1(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc8_:ResourceVO = null;
         var _loc7_:String = null;
         var _loc3_:Class = null;
         var _loc4_:MovieClip = null;
         if(!mc_effect4_2Class)
         {
            _loc5_ = _manConfigVo.resourcesId;
            _loc8_ = ResourceManager.getIns().getResourcesByID(_loc5_);
            _loc7_ = _loc8_.getManNormalURL();
            _loc3_ = AssetManager.getIns().getClass(_loc7_,"mc_effect4_2");
            mc_effect4_2Class = _loc3_;
         }
         if(!_mcs[param1])
         {
            _loc4_ = new mc_effect4_2Class();
            _mcs.push(_loc4_);
         }
         _loc4_ = _mcs[param1];
         _loc4_.x = mc_effect4_2_mcPos[param1].x - BattleMap.Ins.x;
         _loc4_.y = mc_effect4_2_mcPos[param1].y;
         _loc4_.gotoAndPlay(1);
         BattleMap.Ins.addChild2(_loc4_);
         var _loc6_:SkillConfigVO = this._skillConfigVo4.clone();
         _loc6_.shootFrame = 1;
         _loc6_.shootSpeedX = 0;
         _loc6_.shootSpeedY = 0;
         _loc6_.shootTime = 4000;
         _loc6_.alone = 1;
         _loc6_.arrow = 1;
         _loc6_.x = _loc6_.y = 0;
         var _loc9_:Vector2D = new Vector2D();
         var _loc2_:SkillEntity = this.addSKillEntity("effect4_2",_loc6_,_loc9_,true,this.userVo.campId);
         this._effect4_2s.push(_loc2_);
         _loc2_;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
         if(param1 == "effect4_2")
         {
         }
         return _loc14_;
      }
   }
}

