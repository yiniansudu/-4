package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.proxys.DragonFactory;
   import models.skills.SkillMove;
   import models.skills.SkillParam;
   import models.skills.SkillSummon;
   import models.vo.BuffConfigVO;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4043 extends MonsterEntity
   {
      
      private var summonCfg:Object = {
         "type":"summon",
         "locateTarget":0,
         "summonOffsetDir":0,
         "x":0,
         "y":0,
         "mids":[4101,1],
         "shootFrame":1,
         "hurtMans":[],
         "layer":[]
      };
      
      private var summonSkc:SkillConfigVO = new SkillConfigVO();
      
      private var otherBoss:Array = [];
      
      private var effect3_2:SkillEntity;
      
      private var effect3_1:Bitmap;
      
      private var effect3_1Sprite:Sprite;
      
      private var bd:BitmapData;
      
      private var d:*;
      
      private var effect3_1Offset:Array = [66,-66];
      
      private var dtTime:Number = 0;
      
      private var backTime:Number;
      
      public function E4043()
      {
         super();
         var _loc1_:BuffVO = new BuffVO();
         summonCfg.jinzuBuff = _loc1_;
         _loc1_.config = new BuffConfigVO();
         _loc1_.config.type = 3;
         summonCfg.jinzuBuff = _loc1_;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.effect3_1Offset = this.userVo.configVo.param2.skill3.effect3_1Offset;
               this.backTime = this.userVo.configVo.param2.skill3.backTime;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!effect3_1Offset)
         {
            effect3_1Offset = [66,-66];
         }
         if(isNaN(backTime))
         {
            backTime = 200;
         }
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         var _loc2_:DragonFactory = null;
         super.setAssets(param1);
         if(this.assetDict)
         {
            bd = new BitmapData(3,3,false,0);
            this.effect3_1 = new Bitmap(bd);
            this.effect3_1.y = -11;
            effect3_1Sprite = new Sprite();
            this.effect3_1Sprite.x = effect3_1Offset[0] * this.direction;
            this.effect3_1Sprite.y = effect3_1Offset[1];
            effect3_1Sprite.addChild(this.effect3_1);
            Sprite(this._display.getChildAt(0)).addChild(effect3_1Sprite);
            _loc2_ = this.assetDict["actionSkillFactory"]["effect3_1"].fac;
            d = _loc2_.getTextureDisplay("qietu/位图 1");
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Body = null;
         super.advanceTime(param1);
         var _loc3_:Boolean = true;
         _loc4_ = 0;
         while(_loc4_ < otherBoss.length)
         {
            if(otherBoss[_loc4_] && !otherBoss[_loc4_].isDie)
            {
               _loc3_ = false;
               if(summonCfg.hurtMans[_loc4_])
               {
                  _loc2_ = otherBoss[_loc4_].body;
                  if(_loc2_)
                  {
                     _loc2_.position.setxy(summonCfg.hurtMans[_loc4_].position.x,summonCfg.hurtMans[_loc4_].position.y);
                  }
               }
            }
            if(otherBoss[_loc4_] && otherBoss[_loc4_].isDie)
            {
               if(summonCfg.hurtMans[_loc4_])
               {
                  summonCfg.hurtMans[_loc4_].removeBuffs(summonCfg.jinzuBuff);
               }
               if(summonCfg.hurtMans[_loc4_])
               {
                  summonCfg.hurtMans[_loc4_].setYun(false);
               }
               otherBoss[_loc4_] = null;
               summonCfg.hurtMans[_loc4_] = null;
            }
            _loc4_++;
         }
         if(_loc3_ && otherBoss.length > 0)
         {
            summonCfg.hurtMans.length = 0;
            otherBoss.length = 0;
         }
      }
      
      override public function updateDisplay() : void
      {
         var _loc4_:Vector2D = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Matrix = null;
         var _loc2_:Vector2D = null;
         var _loc1_:Number = NaN;
         super.updateDisplay();
         if(effect3_2)
         {
            this.effect3_1Sprite.x = effect3_1Offset[0] * this.direction;
            _loc4_ = effect3_2.position.subtract(new Vector2D(this.position.x + this.effect3_1Offset[0] * this.direction,this.position.y + this.effect3_1Offset[1]));
            _loc5_ = _loc4_.length + 1;
            if(!effect3_2.deleted)
            {
               bd.dispose();
               bd = new BitmapData(_loc5_,22,true,0);
               effect3_1.bitmapData = bd;
               effect3_1Sprite.rotation = _loc4_.angle2;
               _loc6_ = 0;
               while(_loc6_ < Math.ceil(_loc5_ / 15))
               {
                  _loc3_ = new Matrix(1,0,0,1,_loc6_ * 16);
                  bd.draw(d,_loc3_);
                  _loc6_++;
               }
               dtTime += 33;
               if(dtTime >= effect3_2.skillConfigVo.shootTime)
               {
                  _loc2_ = effect3_2.position;
                  _loc1_ = _loc5_ / (backTime / 1000) / 3;
                  _loc4_.normalize();
                  new SkillMove(this,new SkillParam({
                     "syncAcState":0,
                     "shootSpeedX":Math.abs(_loc4_.x * _loc1_),
                     "fixedSpeed":0,
                     "toClearShoot":1,
                     "calSpeedByDistance":0,
                     "targetFixedPos":"0,",
                     "shootSpeedY":_loc4_.y * _loc1_,
                     "shootTime":backTime,
                     "shootFrame":1,
                     "type":"move"
                  }),new SkillConfigVO());
                  dtTime = -11000;
               }
            }
            else
            {
               bd.dispose();
               effect3_2 = null;
               dtTime = 0;
            }
         }
      }
      
      override public function attacked3(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null, param4:PlayerEntity = null) : void
      {
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         super.attacked3(param1,param2,param3,param4);
         if(param1 is RoleEntity)
         {
            if(param4 && param4 is SkillEntity && SkillEntity(param4).effName == "effect2_1")
            {
               _loc5_ = false;
               _loc7_ = 0;
               while(_loc7_ < summonCfg.hurtMans.length)
               {
                  if(summonCfg.hurtMans[_loc7_] && summonCfg.hurtMans[_loc7_].Id == param1.Id)
                  {
                     _loc5_ = true;
                     break;
                  }
                  _loc7_++;
               }
               if(!_loc5_)
               {
                  _loc6_ = {
                     "type":"summon",
                     "locateTarget":0,
                     "summonOffsetDir":0,
                     "x":0,
                     "y":0,
                     "mids":[4101,1],
                     "shootFrame":0
                  };
                  _loc6_.x = param1.position.x;
                  _loc6_.y = param1.position.y;
                  _loc6_.layer = param1.layerIndex + 2;
                  summonCfg.layer.push(param1.layerIndex + 2);
                  new SkillSummon(this,new SkillParam(_loc6_),summonSkc);
                  summonCfg.hurtMans.push(param1);
                  param1.setYun(true);
                  param1.addBuffs(summonCfg.jinzuBuff);
               }
            }
         }
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:RoleEntity = null;
         super.addSon(param1);
         if(param1 && param1.userVo && param1.userVo.charID == this.summonCfg.mids[0])
         {
            this.otherBoss.push(param1);
            _loc2_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               if(_loc3_)
               {
                  _loc3_.addHatred(param1.userVo.entitieId,90000);
               }
               _loc4_++;
            }
            param1.setLayerIndex(summonCfg.layer.shift());
            try
            {
               BattleMap.Ins.swapManLayerChild();
            }
            catch(error:Error)
            {
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect3_2")
         {
            effect3_2 = _loc14_;
         }
         return _loc14_;
      }
      
      override public function destory() : void
      {
         super.destory();
         if(bd)
         {
            bd.dispose();
            bd = null;
         }
      }
      
      override public function getLocateTargetPosition2(param1:Vector2D, param2:SkillParam) : Vector2D
      {
         var _loc3_:Vector2D = null;
         if(param2 && param2.assetLink && param2.assetLink[0] == "effect4_1")
         {
            _loc3_ = getTargetPos();
            if(this.direction == 1)
            {
               _loc3_.x = this.screenRange.x;
            }
            else if(this.direction == -1)
            {
               _loc3_.x = this.screenRange.x + this.screenRange.width;
            }
            return _loc3_;
         }
         return super.getLocateTargetPosition2(param1,param2);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
   }
}

