package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3856 extends MonsterEntity
   {
      
      private var paths:Object = {};
      
      private var currPathName:Object;
      
      private var currPath:Array;
      
      private var currPathInd:int = 0;
      
      private var _effect3_2:Entity;
      
      private var effect4_checkBuffIds:Array;
      
      private var devLocal_addBuffs:Array;
      
      private var effect4_removeSelfBuffs:Array;
      
      private var effect4_addSelfBuffsDelay:Number;
      
      private var delayAddBuffTime:Number;
      
      public function E3856()
      {
         super();
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff(this.devLocal_addBuffs,null,1,this.userVo);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.effect4_checkBuffIds = [];
         this.effect4_addSelfBuffsDelay = 30000;
         effect4_removeSelfBuffs = [];
         devLocal_addBuffs = [];
         if(this.userVo.configVo.param2)
         {
            this.devLocal_addBuffs = this.userVo.configVo.param2.addBuffs || [];
            this.effect4_checkBuffIds = this.userVo.configVo.param2.skill4.checkBuffIds || [];
            this.effect4_removeSelfBuffs = this.userVo.configVo.param2.skill4.removeSelfBuffs || [];
            this.effect4_addSelfBuffsDelay = this.userVo.configVo.param2.skill4.addSelfBuffsDelay;
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         var _loc2_:String = null;
         super.onNormalTextureReady();
         getRes();
         var _loc4_:Array = resourceVo.jsonCfgs.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            _loc3_ = _loc1_.split("/");
            _loc2_ = _loc3_[1];
            if(!this.paths)
            {
               this.paths = {};
            }
            checkpath(_loc2_,_loc1_);
            _loc5_++;
         }
      }
      
      private function checkpath(param1:String, param2:String) : void
      {
         this.currPathName = param2;
         var _loc3_:String = currPathName + ".json";
         _loc3_ = AssetsURL.getAssetsUrl("man/" + _loc3_);
         AssetManager.getIns().loadAsset(_loc3_,"bytes",ont1);
      }
      
      private function ont1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:Object = JSON.parse(_loc2_.data);
         this.paths[_loc3_.name] = _loc3_.pos;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(delayAddBuffTime > 0)
         {
            delayAddBuffTime -= param1;
            if(delayAddBuffTime <= 0)
            {
               this.delayAddBuffTime = 0;
               this.addBuff1();
            }
         }
         flyEffect3_2();
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel == "effect4_checkBuffs")
         {
            this.checkBuff(getPlayer1());
            this.checkBuff(getPlayer2());
         }
         else if(param1.frameLabel == "effect2_addSon")
         {
         }
      }
      
      private function checkBuff(param1:PlayerEntity) : void
      {
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         if(!param1)
         {
            return;
         }
         var _loc7_:Boolean = false;
         _loc8_ = 0;
         while(_loc8_ < this.effect4_checkBuffIds.length)
         {
            _loc5_ = int(this.effect4_checkBuffIds[_loc8_]);
            _loc2_ = 1;
            while(_loc2_ <= 10)
            {
               _loc3_ = _loc5_ * 100 + _loc2_;
               _loc4_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,_loc3_);
               if(_loc4_)
               {
                  BuffModelManager.getIns().del(_loc4_);
                  _loc6_ = 0;
                  while(_loc6_ < this.effect4_removeSelfBuffs.length)
                  {
                     BuffModelManager.getIns().delByconfigId(this.userVo.entitieId,this.effect4_removeSelfBuffs[_loc6_]);
                     _loc6_++;
                  }
                  if(this.delayAddBuffTime == 0)
                  {
                     this.delayAddBuffTime = this.effect4_addSelfBuffsDelay;
                  }
                  _loc7_ = true;
                  break;
               }
               _loc2_++;
            }
            if(_loc7_)
            {
               break;
            }
            _loc8_++;
         }
         if(!_loc7_)
         {
            param1.userVo.setHP(0);
         }
      }
      
      private function flyEffect3_2() : void
      {
         var _loc1_:Array = null;
         var _loc4_:Vec2 = null;
         var _loc2_:Vec2 = null;
         var _loc3_:Number = NaN;
         if(this._effect3_2)
         {
            if(this.currPathInd < this.currPath.length)
            {
               _loc1_ = this.currPath[currPathInd];
               _loc4_ = new Vec2(_loc1_[0] + position.x,_loc1_[1] + position.y);
               _loc2_ = this.body.position;
               _loc3_ = Number(_loc1_[2]);
               this._effect3_2.body.position = _loc4_;
               this._effect3_2.body.rotation = _loc3_;
               currPathInd += 1;
            }
            else
            {
               SimpleTextLog.getIns().log2("到路径尾巴了");
               this._effect3_2.destory();
               this._effect3_2 = null;
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect3_2")
         {
            this._effect3_2 = _loc14_;
            this.currPath = this.paths[param1];
            this.currPathInd = 0;
         }
         return _loc14_;
      }
   }
}

