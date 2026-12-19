package models.vo.pet
{
   import com.game.utils.VoBasic;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   
   public class PetEquipVo extends VoBasic
   {
      
      public static const ARMET:String = "armet";
      
      public static const ARMOUR:String = "armour";
      
      public static const GLOVE:String = "glove";
      
      public static const CALIGA:String = "caliga";
      
      public var armet:ItemVo;
      
      public var armour:ItemVo;
      
      public var glove:ItemVo;
      
      public var caliga:ItemVo;
      
      private var _itemVos:Vector.<ItemVo>;
      
      public var petInfoVo:PetInfoVo;
      
      public function PetEquipVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc3_:ItemVo = null;
         _itemVos = new Vector.<ItemVo>();
         for(var _loc2_:String in param1)
         {
            _loc4_ = param1[_loc2_];
            if(_loc4_ && isNaN(_loc4_))
            {
               _loc3_ = new ItemVo();
               _loc3_.buildFromObject(_loc4_);
               _itemVos.push(_loc3_);
               if(_loc2_ == "armet")
               {
                  armet = _loc3_;
               }
               else if(_loc2_ == "armour")
               {
                  armour = _loc3_;
               }
               else if(_loc2_ == "glove")
               {
                  glove = _loc3_;
               }
               else if(_loc2_ == "caliga")
               {
                  caliga = _loc3_;
               }
            }
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(itemVos)
         {
            _loc1_ = 0;
            while(_loc1_ < itemVos.length)
            {
               updateRoleProperty(itemVos[_loc1_],1);
               _loc1_++;
            }
         }
      }
      
      public function get itemVos() : Vector.<ItemVo>
      {
         return _itemVos;
      }
      
      public function addItem(param1:ItemVo) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getPropPart(param1.id);
         removeItem(param1);
         _itemVos.push(param1);
         if(_loc2_ == "armet")
         {
            armet = param1;
         }
         else if(_loc2_ == "armour")
         {
            armour = param1;
         }
         else if(_loc2_ == "glove")
         {
            glove = param1;
         }
         else if(_loc2_ == "caliga")
         {
            caliga = param1;
         }
         updateRoleProperty(param1,1);
      }
      
      public function removeItem(param1:ItemVo) : ItemVo
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:String = null;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            if(_loc3_.id == param1.id || _loc3_.entityId == param1.entityId)
            {
               _loc2_ = ItemVoManager.getIns().getPropPart(param1.id);
               if(_loc2_ == "armet")
               {
                  armet = null;
               }
               else if(_loc2_ == "armour")
               {
                  armour = null;
               }
               else if(_loc2_ == "glove")
               {
                  glove = null;
               }
               else if(_loc2_ == "caliga")
               {
                  caliga = null;
               }
               _itemVos.splice(_loc4_,1);
               updateRoleProperty(_loc3_,-1);
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function removeItemByPart(param1:String) : ItemVo
      {
         var _loc2_:ItemVo = null;
         var _loc3_:String = null;
         for each(_loc2_ in _itemVos)
         {
            _loc3_ = ItemVoManager.getIns().getPropPart(_loc2_.id);
            if(_loc3_ == param1)
            {
               break;
            }
         }
         if(_loc2_)
         {
            return removeItem(_loc2_);
         }
         return null;
      }
      
      public function hasItemByPart(param1:String) : Boolean
      {
         var _loc3_:String = null;
         for each(var _loc2_:ItemVo in _itemVos)
         {
            _loc3_ = ItemVoManager.getIns().getPropPart(_loc2_.id);
            if(_loc3_ == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getItemByEntityId(param1:String) : ItemVo
      {
         for each(var _loc2_:ItemVo in _itemVos)
         {
            if(_loc2_.entityId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function updateItemVo(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         for each(var _loc3_:ItemVo in _itemVos)
         {
            if(_loc3_.entityId == param1.entityId)
            {
               removeItem(_loc3_);
               _loc2_ = new ItemVo();
               _loc2_.buildFromObject(param1);
               addItem(_loc2_);
               break;
            }
         }
      }
      
      public function reUpdateRoleProperty(param1:UserVO) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _itemVos.length)
         {
            _loc3_ = _itemVos[_loc4_];
            _loc2_ = 1;
            param1.updateByPname("hpMax",_loc3_["hpMax"] * _loc2_);
            param1.updateByPname("mpMax",_loc3_["mpMax"] * _loc2_);
            param1.updateByPname("atk",_loc3_["atk"] * _loc2_);
            param1.updateByPname("phyDef",_loc3_["phyDef"] * _loc2_);
            param1.updateByPname("magRes",_loc3_["magRes"] * _loc2_);
            param1.updateByPname("reduceMagDef",_loc3_["reduceMagDef"] * _loc2_);
            param1.updateByPname("hit",_loc3_["hit"] * _loc2_);
            param1.updateByPname("dodge",_loc3_["dodge"] * _loc2_);
            param1.updateByPname("critical",_loc3_["critical"] * _loc2_);
            param1.updateByPname("toughness",_loc3_["toughness"] * _loc2_);
            param1.updateByPname("lucky",_loc3_["lucky"] * _loc2_);
            param1.updateByPname("guardian",_loc3_["guardian"] * _loc2_);
            param1.updateByPname("reHP",_loc3_["reHP"] * _loc2_);
            param1.updateByPname("reMP",_loc3_["reMP"] * _loc2_);
            param1.updateByPname("suckBlood",_loc3_["suckBlood"] * _loc2_);
            param1.updateByPname("backLash",_loc3_["backLash"] * _loc2_);
            _loc4_++;
         }
      }
      
      private function updateRoleProperty(param1:ItemVo, param2:int) : void
      {
         petInfoVo.petConfigVo["hpMax"] += param1["hpMax"] * param2;
         petInfoVo.petConfigVo["mpMax"] += param1["mpMax"] * param2;
         petInfoVo.petConfigVo["atk"] += param1["atk"] * param2;
         petInfoVo.petConfigVo["phyDef"] += param1["phyDef"] * param2;
         petInfoVo.petConfigVo["magRes"] += param1["magRes"] * param2;
         petInfoVo.petConfigVo["reduceMagDef"] += param1["reduceMagDef"] * param2;
         petInfoVo.petConfigVo["hit"] += param1["hit"] * param2;
         petInfoVo.petConfigVo["dodge"] += param1["dodge"] * param2;
         petInfoVo.petConfigVo["critical"] += param1["critical"] * param2;
         petInfoVo.petConfigVo["toughness"] += param1["toughness"] * param2;
         petInfoVo.petConfigVo["lucky"] += param1["lucky"] * param2;
         petInfoVo.petConfigVo["guardian"] += param1["guardian"] * param2;
         petInfoVo.petConfigVo["reHP"] += param1["reHP"] * param2;
         petInfoVo.petConfigVo["reMP"] += param1["reMP"] * param2;
         petInfoVo.petConfigVo["xMove"] += param1["xMove"] * param2;
         petInfoVo.petConfigVo["suckBlood"] += param1["suckBlood"] * param2;
         petInfoVo.petConfigVo["backLash"] += param1["backLash"] * param2;
      }
   }
}

