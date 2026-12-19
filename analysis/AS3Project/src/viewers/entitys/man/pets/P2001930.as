package viewers.entitys.man.pets
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class P2001930 extends PetEntity
   {
      
      private var buff142_2:Number;
      
      private var buff142_1:Number;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _attacked:Vector.<PlayerEntity> = new Vector.<PlayerEntity>();
      
      private var _maxTime:int;
      
      private var dis:Number;
      
      public function P2001930()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            this.buff142_1 = this.userVo.configVo.param2.buff142_1;
            this.buff142_2 = this.userVo.configVo.param2.buff142_2;
         }
         catch(error:Error)
         {
         }
         if(isNaN(buff142_1))
         {
            buff142_1 = 1420001;
         }
         if(isNaN(buff142_2))
         {
            buff142_2 = 1420002;
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         _skillConfigVo1 = skillConfigVo;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:int = 0;
         var _loc3_:PlayerEntity = null;
         var _loc6_:Number = NaN;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:BuffVO = null;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(_attacked.length > 0)
         {
            _loc4_ = -1;
            if(dis > 0)
            {
               this.userVo.updatePropertyByBuff(-dis,"backLash");
            }
            dis = 0;
            _loc7_ = this.userVo.allbackLash;
            SimpleTextLog.getIns().log2("宠物反伤值" + _loc7_);
            _maxTime = 0;
            _loc10_ = 0;
            while(_loc10_ < _attacked.length)
            {
               _loc3_ = _attacked[_loc10_];
               if(!(_loc3_ && _loc3_.isDie))
               {
                  _loc6_ = _loc3_.userVo.allsuckBlood;
                  if(_loc6_ > _loc4_)
                  {
                     _loc4_ = _loc6_;
                     _loc5_ = _loc3_.getBuff142() || [];
                     _loc9_ = 0;
                     while(_loc9_ < _loc5_.length)
                     {
                        _loc8_ = _loc5_[_loc9_][0];
                        if(_loc8_.attUserVo.entitieId == this.userVo.entitieId)
                        {
                           _loc2_ = _loc8_.config.time - _loc8_.currTime;
                           if(_loc2_ >= _maxTime)
                           {
                              _maxTime = _loc2_;
                           }
                        }
                        _loc9_++;
                     }
                  }
               }
               _loc10_++;
            }
            SimpleTextLog.getIns().log2("敌方吸血最高" + _loc4_,"时长" + _maxTime);
            if(_loc7_ <= _loc4_)
            {
               dis = _loc4_ - _loc7_;
               this.userVo.updatePropertyByBuff(dis,"backLash");
               SimpleTextLog.getIns().log2("改变后宠物反伤值" + this.userVo.allbackLash);
            }
         }
         _attacked.length = 0;
         if(_maxTime > 0)
         {
            _maxTime -= param1;
            if(_maxTime <= 0)
            {
               if(dis > 0)
               {
                  this.userVo.updatePropertyByBuff(-dis,"backLash");
                  dis = 0;
               }
            }
         }
      }
      
      private function getBuffId(param1:Number) : Number
      {
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = getSkillConfigVo(71);
         }
         var _loc2_:int = this._skillConfigVo1.getRealLevel;
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         return param1 * 100 + _loc2_;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         _loc4_ = null;
         var _loc7_:int = 0;
         _loc5_ = null;
         super.attacked2(param1,param2,param3);
         if(param3 && param1 && _skillConfigVo1 && param3.id == _skillConfigVo1.id)
         {
            _loc4_ = param1.getBuff142();
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc6_][0];
               if(_loc5_.attUserVo.entitieId == this.userVo.entitieId)
               {
                  _attacked.push(param1);
               }
               _loc6_++;
            }
         }
         if(param3 && param3.assetLink && param3.assetLink[0] == "aoyiSkill_1" && param1)
         {
            _loc4_ = param1.getBuff142();
            if(_loc4_ && _loc4_.length > 0)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc5_ = _loc4_[_loc7_][0];
                  if(_loc5_.attUserVo.entitieId == this.userVo.entitieId)
                  {
                     BuffModelManager.getIns().del(_loc5_);
                     BuffModelManager.getIns().createBuff([getBuffId(this.buff142_2)],null,1,param1.userVo,this.userVo);
                     break;
                  }
                  _loc7_++;
               }
            }
         }
      }
   }
}

