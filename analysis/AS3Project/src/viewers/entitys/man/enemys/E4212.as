package viewers.entitys.man.enemys
{
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.others.ImageEntity;
   
   public class E4212 extends MonsterEntity
   {
      
      private var mids:Array;
      
      private var logic:Object;
      
      private var _midFollow:Boolean;
      
      private var _enemyObj:Object;
      
      private var skill5Cfg:Object;
      
      private var progress:MovieClip;
      
      private var tip:ImageEntity;
      
      private var otherMid:int;
      
      public function E4212()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:* = undefined;
         super.onCreateAfter();
         this.isHide = true;
         if(this.userVo.configVo.param2)
         {
            this.mids = this.userVo.configVo.param2.control_mid;
            this.logic = this.userVo.configVo.param2.logic;
            this.skill5Cfg = this.userVo.configVo.param2.skill5;
            this.otherMid = this.userVo.configVo.param2.otherMid || 4217;
         }
         if(!this.logic)
         {
            this.logic = {
               "reHpRatio":0.3,
               "reHpDelayTime":2000
            };
         }
         this._enemyObj = {};
         tip = BattleMap.Ins.map.getEntityByName("tip") as ImageEntity;
         if(tip)
         {
            _loc1_ = tip.getDisplayLayer(1).getChildAt(0);
            if(_loc1_)
            {
               progress = _loc1_ as MovieClip;
               hideTip();
            }
         }
      }
      
      private function hideTip() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.mids.length)
         {
            progress["t_" + this.mids[_loc1_]].visible = false;
            progress["t_" + this.mids[_loc1_]].visible = false;
            _loc1_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:RoleEntity = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:RoleEntity = null;
         var _loc3_:RoleEntity = null;
         super.advanceTime(param1);
         if(!_midFollow)
         {
            _loc5_ = 0;
            _loc11_ = 0;
            while(_loc11_ < this.mids.length)
            {
               _loc8_ = int(this.mids[_loc11_]);
               _loc7_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc8_) as RoleEntity;
               if(_loc7_)
               {
                  _loc5_++;
                  if(!_loc7_.userVo.otherData)
                  {
                     _loc7_.userVo.otherData = {
                        "logic":JSON.parse(JSON.stringify(this.logic)),
                        "skill5Cfg":this.skill5Cfg
                     };
                  }
                  this._enemyObj[_loc8_] = _loc7_;
               }
               _loc11_++;
            }
            if(_loc5_ == this.mids.length)
            {
               _midFollow = true;
            }
         }
         var _loc4_:int = 0;
         for each(var _loc9_:RoleEntity in _enemyObj)
         {
            if(_loc9_ && _loc9_.userVo.otherData.logic.isStun)
            {
               _loc6_++;
               if(!_loc9_.userVo.otherData.logic.progress)
               {
                  _loc9_.userVo.otherData.logic.progress = 1;
                  if(tip)
                  {
                     tip.active = true;
                  }
                  if(progress)
                  {
                     hideTip();
                     progress["t_" + _loc9_.userVo.charID].visible = true;
                  }
               }
            }
            else if(_loc9_ && !_loc9_.userVo.otherData.logic.isStun && _loc9_.userVo.otherData.logic.progress == 1)
            {
               _loc9_.userVo.otherData.logic.progress = 0;
               if(tip)
               {
                  tip.active = false;
               }
            }
            if(_loc9_.userVo.otherData.logic.progress)
            {
               if(progress)
               {
                  _loc2_ = Math.round(_loc9_.userVo.otherData.logic.time / 1000) + 1;
                  progress["mc_d"].gotoAndStop(_loc2_);
               }
            }
            if(_loc9_ && _loc9_.userVo && _loc9_.userVo.isDie)
            {
               _loc4_++;
            }
         }
         if(_loc6_ >= this.mids.length || _loc4_ >= this.mids.length)
         {
            try
            {
               this.goToDieNoKillBySelf();
               for each(_loc10_ in _enemyObj)
               {
                  if(_loc10_)
                  {
                     _loc10_.userVo.setHP(0);
                     _loc10_.userVo.otherData.logic.isStun = false;
                  }
               }
               for each(_loc10_ in _enemyObj)
               {
                  if(_loc10_)
                  {
                     _loc10_.advanceTime(33);
                  }
               }
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityChar(this.otherMid) as RoleEntity;
               if(_loc3_)
               {
                  _loc3_.goToDieNoKillBySelf();
               }
            }
            catch(error:Error)
            {
            }
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:RoleEntity = null;
         super.toAttack(param1);
         _loc4_ = 0;
         while(_loc4_ < this.mids.length)
         {
            _loc3_ = int(this.mids[_loc4_]);
            _loc2_ = this._enemyObj[_loc3_];
            if(_loc2_)
            {
               _loc2_.toAttack(param1);
            }
            _loc4_++;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(tip)
         {
            tip.active = false;
         }
      }
      
      override public function GetChildNum() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_midFollow)
         {
            for each(var _loc3_:RoleEntity in _enemyObj)
            {
               if(_loc3_)
               {
                  _loc1_++;
               }
               if(_loc3_ && _loc3_.userVo.otherData.logic.isStun)
               {
                  _loc2_++;
               }
            }
         }
         return _loc1_ - _loc2_;
      }
   }
}

