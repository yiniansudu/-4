package viewers.entitys.man.pets
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.character.ActionState;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class P2002030 extends PetEntity
   {
      
      private var buffId_xindong:int;
      
      private var xindongBuffInterval:int;
      
      private var xdMax0:int;
      
      private var xdMax1:int;
      
      private var currXdMax:int;
      
      private var xdTime:int;
      
      private var _friend:Object;
      
      private var noCatchMids:Array;
      
      private var _attackedMans:Array;
      
      private var buffId_zaoxian:int;
      
      private var buffId_couhen:int;
      
      private var buffId_yunxian:int;
      
      private var buffId_meihuo:int;
      
      private var ui0:MovieClip;
      
      private var ui1:MovieClip;
      
      private var currUI:MovieClip;
      
      private var uiOffset:Array;
      
      private var _u:int;
      
      private var xindongSkillId:int;
      
      private var _xdSkc:SkillConfigVO;
      
      private var lv:int;
      
      private var xindongSkillCd:int;
      
      private var curr_xindongSkillCd:int;
      
      private var xdState:int = 0;
      
      private var _ars:Array;
      
      private var angs:Array;
      
      private var aoyiSprite:Sprite;
      
      private var aoyiSkillCfg:Object;
      
      private var xindongCfg:Object;
      
      private var compatAttackBoxFallbackLogged:Boolean;
      
      private var compatDirectHitLogged:Boolean;
      
      public function P2002030()
      {
         super();
      }
      
      private function get isLiPetCompatibility() : Boolean
      {
         var _loc1_:int = 0;
         if(this.userVo && this.userVo.configVo)
         {
            _loc1_ = this.userVo.configVo.id;
         }
         return _loc1_ >= 2002040 && _loc1_ <= 2002061;
      }
      
      override protected function getABTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:Vector.<Texture> = null;
         if(this.isLiPetCompatibility && param1 >= 41 && param1 <= 45 && this._assetDict)
         {
            _loc2_ = ActionState.getName(param1);
            _loc3_ = this._assetDict["ab"];
            if(!_loc3_ || !_loc3_[_loc2_])
            {
               _loc4_ = super.getHBTextureByActionState(param1);
               if(_loc4_ && _loc4_.length > 0)
               {
                  if(!this.compatAttackBoxFallbackLogged)
                  {
                     SimpleTextLog.getIns().log2("LiPet attack box fallback",this.userVo.configVo.id,_loc2_);
                     this.compatAttackBoxFallbackLogged = true;
                  }
                  return _loc4_;
               }
            }
         }
         return super.getABTextureByActionState(param1);
      }
      
      override protected function hitTest(param1:ICollide) : Boolean
      {
         var _loc2_:Number = Number(NaN);
         var _loc3_:Number = Number(NaN);
         var _loc4_:Number = Number(NaN);
         if(this.isLiPetCompatibility && this.currentActionState >= 41 && this.currentActionState <= 45 && param1 is Entity)
         {
            _loc2_ = Entity(param1).position.x - this.position.x;
            _loc3_ = Entity(param1).position.y - this.position.y;
            _loc4_ = this.compatAttackRange;
            if(Math.abs(_loc3_) <= 260 && (this.direction == 1 && _loc2_ >= -80 && _loc2_ <= _loc4_ || this.direction == -1 && _loc2_ <= 80 && _loc2_ >= -_loc4_))
            {
               if(!this.compatDirectHitLogged)
               {
                  SimpleTextLog.getIns().log2("LiPet direct hit fallback",this.userVo.configVo.id,this.currentActionState);
                  this.compatDirectHitLogged = true;
               }
               return true;
            }
         }
         return super.hitTest(param1);
      }
      
      private function get compatAttackRange() : Number
      {
         var _loc1_:int = 0;
         if(this.userVo && this.userVo.configVo)
         {
            _loc1_ = this.userVo.configVo.id;
         }
         if(_loc1_ >= 2002060)
         {
            return 320;
         }
         if(_loc1_ >= 2002050)
         {
            return 260;
         }
         return 180;
      }
      
      private function get currXd() : int
      {
         if(!this.userVo)
         {
            return 0;
         }
         if(!this.userVo.otherData)
         {
            return 0;
         }
         return int(this.userVo.otherData.xindong) || 0;
      }
      
      private function set currXd(param1:int) : void
      {
         if(!this.userVo)
         {
            return;
         }
         if(!this.userVo.otherData)
         {
            this.userVo.otherData = {};
         }
         this.userVo.otherData.xindong = param1;
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:SkillConfigVO;
         super.onCreateAfter();
         if(this.isLiPetCompatibility)
         {
            return;
         }
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.buffId_couhen = this.userVo.configVo.param2.buff_couhen;
               this.buffId_zaoxian = this.userVo.configVo.param2.buff_zaoxian;
               this.buffId_yunxian = this.userVo.configVo.param2.buff_yunxian;
               this.buffId_meihuo = this.userVo.configVo.param2.buff_meihuo;
               this.aoyiSkillCfg = this.userVo.configVo.param2.aoyiSkill;
               this.xindongCfg = this.userVo.configVo.param2.xindong;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!this.xindongCfg)
         {
            this.xindongCfg = {
               "C":1,
               "D":1,
               "E":1,
               "buffId":94000101,
               "buffInterval":1000,
               "skillId":8105941,
               "skillCd":11111,
               "uiOffset":[0,-160]
            };
         }
         this.buffId_xindong = xindongCfg.buffId;
         this.xindongBuffInterval = xindongCfg.buffInterval;
         this.xindongSkillId = xindongCfg.skillId;
         this.xindongSkillCd = xindongCfg.skillCd;
         this.uiOffset = this.xindongCfg.uiOffset;
         if(!_xdSkc)
         {
            _xdSkc = SkillModelManager.getIns().getSkillConfigVOByID(this.xindongSkillId).clone();
         }
         this.xindongCfg.skillDefault0 = _xdSkc.skillDefault;
         this.xindongCfg.skillDefault1 = _xdSkc.skillDefault;
         _loc1_ = getSkillConfigVo(756);
         if(_loc1_)
         {
            this.xindongCfg.skillDefault1 = _xdSkc.skillDefault + _loc1_.skillDefault * this.xindongCfg.E;
         }
         this.xdMax0 = this.xindongCfg.skillDefault0 * this.xindongCfg.C * this.userVo.allatk;
         if(!this.buffId_xindong)
         {
            this.buffId_xindong = 94000101;
         }
         if(xindongSkillCd == 0)
         {
            xindongSkillCd = 5000;
         }
         this.xdTime = 100;
         this.curr_xindongSkillCd = 0;
         if(!aoyiSkillCfg)
         {
            aoyiSkillCfg = {"offset":[0,0]};
         }
         _attackedMans = [];
         _friend = {};
         var _loc3_:int = int(_u + 1);
         _u = _loc3_;
         createUI();
         _ars = [];
         changexdMax();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(this.isLiPetCompatibility)
         {
            return;
         }
         var _loc2_:int = int(_u + 1);
         _u = _loc2_;
         createUI();
      }
      
      private function createUI() : void
      {
         var _loc1_:Class = null;
         var _loc2_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc3_:String = null;
         if(_u == 2)
         {
            _loc2_ = _manConfigVo.resourcesId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc2_);
            _loc3_ = _loc4_.getManNormalURL();
            if(!ui0)
            {
               _loc1_ = AssetManager.getIns().getClass(_loc3_,"xindong_0");
               if(_loc1_)
               {
                  ui0 = new _loc1_();
                  ui0.cacheAsBitmap = true;
                  ui0.mcMask.scaleX = 0;
                  ui0.x = uiOffset[0];
                  ui0.y = uiOffset[1];
               }
            }
            if(!ui1)
            {
               _loc1_ = AssetManager.getIns().getClass(_loc3_,"xindong_1");
               if(_loc1_)
               {
                  ui1 = new _loc1_();
                  ui1.cacheAsBitmap = true;
                  ui1.mcMask.scaleX = 0;
                  ui1.x = uiOffset[0];
                  ui1.y = uiOffset[1];
               }
            }
            currUI = ui0;
            if(currUI)
            {
               this.display.addChild(currUI);
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc7_:* = null;
         var _loc6_:int = 0;
         var _loc3_:SkillConfigVO = null;
         if(this.isLiPetCompatibility)
         {
            super.advanceTime(param1);
            return;
         }
         if(xdTime > 0)
         {
            xdTime -= param1;
            if(xdTime <= 0)
            {
               checkPlayerHasXd();
               xdTime += xindongBuffInterval;
            }
         }
         super.advanceTime(param1);
         if(_attackedMans.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _attackedMans.length)
            {
               _loc2_ = _attackedMans[_loc6_];
               if(_loc2_.userVo.type == "pet")
               {
                  _loc5_ = _loc2_;
               }
               else if(_loc2_.userVo.type == "monster" && _loc2_.userVo.boss == 0 && _loc2_.manConfigVo.friendlyAiId > 0)
               {
                  _loc7_ = _loc2_;
               }
               else if(_loc2_.userVo.type == "monster" && _loc2_.userVo.boss == 1)
               {
                  _loc4_ = _loc2_;
               }
               _loc6_++;
            }
            if(_loc4_)
            {
               BuffModelManager.getIns().createBuff([this.buffId_yunxian],null,1,_loc4_.userVo);
            }
            else if(_loc5_)
            {
               BuffModelManager.getIns().createBuff([this.buffId_zaoxian,this.buffId_couhen],null,1,_loc5_.userVo,this.userVo);
            }
            else if(_loc7_)
            {
               BuffModelManager.getIns().createBuff([this.buffId_zaoxian,this.buffId_couhen],null,1,_loc7_.userVo,this.userVo);
            }
            _attackedMans.length = 0;
         }
         if(this.curr_xindongSkillCd > 0)
         {
            this.currXd = 0;
            this.curr_xindongSkillCd -= param1;
            if(this.currUI)
            {
               this.currUI.mcMask.scaleX = this.curr_xindongSkillCd / this.xindongSkillCd;
            }
            return;
         }
         if(this.currUI)
         {
            this.currUI.mcMask.scaleX = this.currXd / this.currXdMax;
            this.currUI.visible = true;
         }
         if(getSkillConfigVo(72) && getSkillConfigVo(72).level > 0)
         {
            if(this.currXd >= this.currXdMax && this.curr_xindongSkillCd <= 0)
            {
               this.currXd = 0;
               this.xdState = 0;
               if(_xdSkc && getSkillConfigVo(72))
               {
                  _xdSkc.level = getSkillConfigVo(72).level;
                  _xdSkc.level2 = getSkillConfigVo(72).level2;
                  _xdSkc.updateBuff();
               }
               _loc3_ = _xdSkc;
               releaseSkc(_loc3_,true);
               this.curr_xindongSkillCd = xindongSkillCd;
               this.changexdMax();
            }
         }
         else if(this.currUI)
         {
            this.currUI.visible = false;
         }
      }
      
      private function changexdMax() : void
      {
         if(xdState == 0)
         {
            this.xdMax0 = this.xindongCfg.skillDefault0 * this.xindongCfg.C * this.userVo.allatk;
            this.currXdMax = this.xdMax0;
            this._xdSkc.skillDefault = this.xindongCfg.skillDefault0;
         }
         else if(xdState == 1)
         {
            if(this.getSkillConfigVo(756))
            {
               this.xdMax1 = this.xdMax0 + this.getSkillConfigVo(756).skillDefault * this.xindongCfg.D * this.userVo.allatk;
            }
            else
            {
               this.xdMax1 = this.xdMax0;
            }
            this.currXdMax = this.xdMax1;
            this._xdSkc.skillDefault = this.xindongCfg.skillDefault1;
         }
         if(currUI && this.display.parent.contains(currUI))
         {
            this.display.removeChild(currUI);
         }
         if(this["ui" + xdState])
         {
            currUI = this["ui" + xdState];
            this.display.addChild(currUI);
         }
      }
      
      private function checkPlayerHasXd() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Entity = null;
         var _loc3_:int = this.userVo.campId;
         if(_loc3_ == 1)
         {
            _loc3_ = 2;
         }
         else if(_loc3_ == 2)
         {
            _loc3_ = 1;
         }
         var _loc2_:Array = BattleModelManager.getIns().getManNoCamp(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_];
            if(!_friend[_loc1_.Id])
            {
               _friend[_loc1_.Id] = 1;
               BuffModelManager.getIns().createBuff([this.buffId_xindong],null,1,_loc1_.userVo,this.userVo);
            }
            _loc4_++;
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(this.isLiPetCompatibility)
         {
            return;
         }
         if(!param1)
         {
            return;
         }
         if(param1 && param1.manConfigVo && this.noCatchMids && this.noCatchMids.indexOf(param1.manConfigVo.id) > -1)
         {
            return;
         }
         if(!param3 || !param3.assetLink)
         {
            return;
         }
         if(param3.assetLink[0] == "effect3_1")
         {
            _attackedMans.push(param1);
         }
         else if(param3.assetLink[0] == "effect3_2")
         {
            BuffModelManager.getIns().createBuff([this.buffId_meihuo * 100 + lv],null,1,param1.userVo);
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(this.isLiPetCompatibility)
         {
            return;
         }
         this.lv = this.getSkillConfigVo(73).getRealLevel;
         if(this.lv < 1)
         {
            this.lv = 1;
         }
      }
      
      override protected function aoyiSkill() : void
      {
         super.aoyiSkill();
         if(this.isLiPetCompatibility)
         {
            return;
         }
         xdState = 1;
         changexdMax();
         toAtt1(skillConfigVo);
      }
      
      private function toAtt1(param1:SkillConfigVO) : void
      {
         var _loc11_:Vector2D = null;
         var _loc10_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:Number = Number(NaN);
         var _loc3_:Number = Number(NaN);
         var _loc9_:Number = Number(NaN);
         var _loc7_:Number = Number(NaN);
         var _loc4_:Object = null;
         var _loc5_:Array = BattleModelManager.getIns().getManByDirDist(this,[]);
         var _loc8_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc8_ && _loc5_.length > 0)
         {
            _loc8_ = _loc5_[0];
         }
         _loc11_ = this.position.clone();
         if(_loc8_)
         {
            _loc11_.setXY(_loc8_.position.x,_loc8_.position.y);
            if(RoleConfigVO(_loc8_.manConfigVo).locateCenter)
            {
               _loc11_.x += _loc8_.direction * RoleConfigVO(_loc8_.manConfigVo).locateCenter.x;
               _loc11_.y += RoleConfigVO(_loc8_.manConfigVo).locateCenter.y;
            }
         }
         _loc11_.x += this.direction * this.aoyiSkillCfg.offset[0];
         _loc11_.y += this.aoyiSkillCfg.offset[1];
         angs = [[1,-10,1,-100,134],[4,-150,-1,65,119],[4,32,1,-56,-71],[8,-158,-1,48,-111],[12,8,1,-172,22],[15,167,-1,81,4],[18,19,1,-71,-104],[26,-27,1,-38,14,["aoyiSkill_2"]],[26,-153,-1,63,39,["aoyiSkill_2"]]];
         _loc10_ = 0;
         while(_loc10_ < angs.length)
         {
            _loc2_ = int(angs[_loc10_][0]);
            _loc6_ = Number(angs[_loc10_][1]);
            _loc3_ = Number(angs[_loc10_][2]);
            _loc9_ = Number(angs[_loc10_][3]);
            _loc7_ = Number(angs[_loc10_][4]);
            _loc4_ = getparam({
               "x":_loc9_,
               "y":_loc7_,
               "shootTime":500,
               "shootSpeedX":0,
               "shootFrame":_loc2_,
               "assetLink":angs[_loc10_][5] || ["aoyiSkill_1"],
               "scaleY":_loc3_
            },_loc6_);
            param1 = param1.clone();
            param1.param = JSON.stringify(_loc4_);
            releaseSkc(param1,true,_loc11_);
            _loc10_++;
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(!this.isLiPetCompatibility && (param1 == "aoyiSkill_1" || param1 == "aoyiSkill_2"))
         {
            param10 = P2Skill5;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      private function getparam(param1:Object, param2:Number, param3:int = 1) : Array
      {
         var _loc4_:Object = {
            "x":param1.x || 0,
            "y":param1.y || 0,
            "shootFrame":param1.shootFrame || 1,
            "shootTime":param1.shootTime || 1,
            "collideWallBomb":0,
            "type":"bullet",
            "shootSpeedX":param1.shootSpeedX || 0,
            "assetLink":param1.assetLink || ["attack1_2"],
            "arrow":param3,
            "alone":param1.alone || 1,
            "dir":1,
            "startAngle":param2,
            "scaleVerticalBullet":1,
            "angle":param2,
            "layerIndex":param1.layerIndex || -1,
            "fixedAssetDir":param1.fixedAssetDir || 0,
            "assetNoVertical":param1.assetNoVertical || 0
         };
         for(var _loc5_ in param1)
         {
            if(_loc4_.hasOwnProperty(_loc5_) == false)
            {
               _loc4_[_loc5_] = param1[_loc5_];
            }
         }
         return [_loc4_];
      }
      
      override public function destory() : void
      {
         super.destory();
         if(this.isLiPetCompatibility)
         {
            return;
         }
         if(_assetDict)
         {
            if(_assetDict.ab)
            {
               this.destroyAb(_assetDict.ab.aoyiSkill_1);
               _assetDict.ab.aoyiSkill_1 = [];
               this.destroyAb(_assetDict.ab.aoyiSkill_2);
               _assetDict.ab.aoyiSkill_2 = [];
            }
         }
      }
      
      private function destroyAb(param1:Object) : void
      {
         var _loc3_:int = 0;
         for each(var _loc2_ in param1)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               Texture(_loc2_[_loc3_]).bd.dispose();
               _loc3_++;
            }
            _loc2_.length = 0;
         }
      }
   }
}

