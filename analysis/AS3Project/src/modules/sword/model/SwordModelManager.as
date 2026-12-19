package modules.sword.model
{
   import com.game.utils.Singleton;
   import models.managers.ClickRoleHead;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SwordLevVo;
   import models.vo.module.SwordYiVo;
   import models.vo.module.SwordYiZhuanJingVo;
   import models.vo.players.ItemVo;
   import modules.swordYi.utils.SwordYiConst;
   import modules.utils.Unify;
   
   public class SwordModelManager extends Singleton
   {
      
      private var _body:Object;
      
      private var _curr:Object;
      
      private var _swordShi:Object;
      
      private var _swordYi:Object;
      
      private var _swordYiAttrs:Object;
      
      public var swordCalcAttr:Boolean = true;
      
      public function SwordModelManager()
      {
         super();
         _swordYiAttrs = {};
      }
      
      public static function getIns() : SwordModelManager
      {
         return Singleton.getIns(SwordModelManager);
      }
      
      public function initData(param1:Object) : void
      {
         _body = param1;
         _curr = _body.p1;
      }
      
      public function initSwordYi(param1:Object) : void
      {
         _swordShi = param1.swordShi || {};
         _swordYi = param1.swordYi || {};
         if(swordCalcAttr)
         {
            swordCalcAttr = false;
            calcAttr();
         }
      }
      
      public function calcAttr() : void
      {
         if(_swordYi.p1)
         {
            this.intAttr(Unify.currPlayer.p1,_swordYi.p1);
         }
         if(_swordYi.p2)
         {
            this.intAttr(Unify.currPlayer.p2,_swordYi.p2);
         }
      }
      
      public function intAttr(param1:UserVO, param2:Object) : void
      {
         var _loc4_:ItemVo = null;
         var _loc6_:SwordYiVo = null;
         var _loc3_:ItemVo = null;
         if(param2.lv > 0)
         {
            _loc4_ = new ItemVo();
            _loc6_ = SwordYiConst.getSwordYiVo(param2.lv);
            _loc4_.buildFromObject(_loc6_.cloneToObject());
            this.applyEquipmentDelta(param1,_loc4_,1);
         }
         var _loc5_:Object = param2.attr;
         if(_loc5_ && Unify.objLength(_loc5_) > 0)
         {
            _loc3_ = new ItemVo();
            _loc3_.buildFromObject(_loc5_);
            this.applyEquipmentDelta(param1,_loc3_,1);
            _swordYiAttrs[param1 == Unify.currPlayer.p2 ? "p2" : "p1"] = _loc3_;
         }
      }
      
      public function setP1P2(param1:int) : void
      {
         if(_body)
         {
            if(param1 == 1)
            {
               _curr = _body.p1;
            }
            else
            {
               _curr = _body.p2;
            }
         }
      }
      
      public function get curr() : Object
      {
         return _curr;
      }
      
      public function updateBody(param1:Object, param2:int = 1) : void
      {
         _curr = param1;
         _body["p" + param2] = param1;
      }
      
      public function get body() : Object
      {
         return _body;
      }
      
      public function getCurrUse(param1:int) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         this.setP1P2(param1);
         for(var _loc4_ in _curr)
         {
            _loc2_ = _curr[_loc4_];
            _loc2_["id"] = _loc4_;
            if(_loc2_.hasOwnProperty("use"))
            {
               if(_loc2_["use"] == true)
               {
                  _loc3_ = 0;
                  if(_loc2_.swordShi != null)
                  {
                     if(param1 == 1 && _swordShi.p1[_loc2_.swordShi])
                     {
                        _loc3_ = int(_swordShi.p1[_loc2_.swordShi].lv);
                     }
                     else if(param1 == 2 && _swordShi.p2[_loc2_.swordShi])
                     {
                        _loc3_ = int(_swordShi.p2[_loc2_.swordShi].lv);
                     }
                  }
                  _loc2_.swordShiLevel = _loc3_;
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getHasSword() : Object
      {
         for each(var _loc2_ in _body)
         {
            for each(var _loc1_ in _loc2_)
            {
               if(_loc1_["use"] == true)
               {
                  return true;
               }
            }
         }
         _body;
         return false;
      }
      
      public function clear() : void
      {
         _body = null;
         _curr = null;
      }
      
      public function get hasRed() : Boolean
      {
         var _loc4_:Object = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:SwordLevVo = null;
         var _loc1_:Object = null;
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         if(_body && _body.p1)
         {
            _loc4_ = _body.p1;
            _loc5_ = ItemVoManager.getIns().swordLevVos;
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc6_ = _loc5_[_loc7_];
               _loc1_ = _loc4_[_loc6_.id];
               if(_loc6_.activateId != -1 || _loc6_.promoteId != "-1")
               {
                  if(!_loc1_)
                  {
                     if(Unify.getItemNumById(_loc6_.activateId) >= _loc6_.activateNum)
                     {
                        return true;
                     }
                  }
                  else if(_loc1_.level < 10)
                  {
                     _loc3_ = _loc6_.promoteId.split(";");
                     _loc2_ = _loc6_.promoteNum.split(";");
                     if(Unify.getItemNumById(_loc3_[0]) >= _loc2_[0] && Unify.getItemNumById(_loc3_[1]) >= _loc2_[1])
                     {
                        return true;
                     }
                  }
               }
               _loc7_++;
            }
         }
         return false;
      }
      
      public function upgradeSwordYi(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:SwordYiVo = null;
         var _loc7_:ItemVo = null;
         var _loc5_:ItemVo = null;
         var _loc6_:SwordYiVo = null;
         var _loc2_:int = ClickRoleHead.pNum;
         if(param1.swordYi)
         {
            _swordYi["p" + _loc2_] = param1.swordYi;
            _loc3_ = param1.swordYi;
            _loc4_ = int(_loc3_.lv || 0);
            if(_loc4_ > 0)
            {
               _loc8_ = _loc4_ - 1;
               if(_loc8_ > 0)
               {
                  _loc9_ = SwordYiConst.getSwordYiVo(_loc8_);
                  _loc7_ = new ItemVo();
                  _loc7_.buildFromObject(_loc9_.cloneToObject());
                  this.applyEquipmentDelta(ClickRoleHead.userVo,_loc7_,-1);
               }
            }
            _loc5_ = new ItemVo();
            _loc6_ = SwordYiConst.getSwordYiVo(_loc4_);
            _loc5_.buildFromObject(_loc6_.cloneToObject());
            this.applyEquipmentDelta(ClickRoleHead.userVo,_loc5_,1);
         }
      }
      
      public function updateSwordShiYi(param1:Object) : void
      {
         var _loc5_:UserVO = null;
         var _loc3_:ItemVo = null;
         var _loc4_:Object = null;
         var _loc2_:int = ClickRoleHead.pNum;
         if(param1.swordYi)
         {
            _swordYi["p" + _loc2_] = param1.swordYi;
            _loc5_ = _loc2_ == 1 ? Unify.currPlayer.p1 : Unify.currPlayer.p2;
            _loc3_ = _swordYiAttrs["p" + _loc2_];
            if(_loc3_)
            {
               this.applyEquipmentDelta(_loc5_,_loc3_,-1);
               delete _swordYiAttrs["p" + _loc2_];
            }
            _loc4_ = param1.swordYi.attr;
            if(_loc4_ && Unify.objLength(_loc4_) > 0)
            {
               _loc3_ = new ItemVo();
               _loc3_.buildFromObject(_loc4_);
               this.applyEquipmentDelta(_loc5_,_loc3_,1);
               _swordYiAttrs["p" + _loc2_] = _loc3_;
            }
         }
         if(param1.swordShi)
         {
            _swordShi["p" + _loc2_][param1.swordShi.id] = param1.swordShi;
         }
      }
      
      public function getSwordShi() : Object
      {
         var _loc1_:int = ClickRoleHead.pNum;
         return _swordShi["p" + _loc1_] || {};
      }
      
      public function getSwordYi() : Object
      {
         var _loc1_:int = ClickRoleHead.pNum;
         return _swordYi["p" + _loc1_] || {};
      }
      
      public function get attrOrder() : Object
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Array = null;
         var _loc1_:Object = {};
         var _loc6_:SwordYiZhuanJingVo = SwordYiConst.getZhuanJingVo();
         var _loc4_:Array = _loc6_.open.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            if(_loc5_ == 0)
            {
               _loc2_ = _loc3_.split(",");
               _loc1_[_loc2_[0]] = 0;
               _loc1_[_loc2_[1]] = 1;
            }
            else
            {
               _loc1_[_loc3_] = _loc5_ + 1;
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      private function applyEquipmentDelta(param1:UserVO, param2:ItemVo, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:Array = ["hpMax","mpMax","atk","phyDef","magRes","reduceMagDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP","suckBlood","backLash","soar","sprint"];
         if(param1 == null || param2 == null)
         {
            return;
         }
         for each(_loc4_ in _loc5_)
         {
            if(param2[_loc4_] != null && Number(param2[_loc4_]) != 0)
            {
               param1.updateByPname(_loc4_,Number(param2[_loc4_]) * param3);
            }
         }
      }
   }
}

