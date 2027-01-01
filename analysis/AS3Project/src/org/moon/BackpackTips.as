package org.moon
{
   import modules.utils.PercentText;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.BuffSceneConfigVo;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.SoulBeadVo;
   import models.vo.module.SoulStoneVo;
   import models.vo.module.YiPanVo;
   import models.vo.players.ItemVo;
   import modules.refine.model.RefineModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropType;
   import modules.utils.prop.PropUnDec;
   
   public class BackpackTips extends BasicTips
   {
      
      protected var prop:Prop;
      
      protected var position:String;
      
      protected var userVo:UserVO;
      
      public function BackpackTips(param1:Prop, param2:String, param3:UserVO)
      {
         super();
         position = param2;
         prop = param1;
         userVo = param3;
      }
      
      override protected function render() : void
      {
         var _loc23_:Number = NaN;
         var _loc31_:Array = null;
         var _loc39_:TextField = null;
         var _loc54_:int = 0;
         var _loc62_:Object = null;
         var _loc55_:int = 0;
         var _loc8_:String = null;
         var _loc10_:int = 0;
         var _loc44_:Number = NaN;
         var _loc45_:* = undefined;
         var _loc3_:Object = null;
         var _loc5_:PropVo = null;
         var _loc24_:String = null;
         var _loc53_:int = 0;
         var _loc37_:Object = null;
         var _loc21_:Prop = null;
         var _loc47_:MovieClip = null;
         var _loc59_:SkillConfigVO = null;
         var _loc41_:TextField = null;
         var _loc43_:Array = null;
         var _loc13_:Array = null;
         var _loc1_:int = 0;
         var _loc33_:String = null;
         var _loc6_:Array = null;
         var _loc63_:String = null;
         var _loc50_:String = null;
         var _loc48_:String = null;
         var _loc46_:String = null;
         var _loc25_:int = 0;
         var _loc19_:Object = null;
         var _loc9_:MovieClip = null;
         var _loc27_:MovieClip = null;
         var _loc2_:MovieClip = null;
         var _loc28_:Number = NaN;
         var _loc40_:Number = NaN;
         var _loc42_:BuffSceneConfigVo = null;
         var _loc34_:Array = null;
         var _loc15_:Array = null;
         var _loc52_:int = 0;
         var _loc56_:MovieClip = null;
         var _loc58_:PropUnDec = null;
         var _loc14_:Array = null;
         var _loc18_:int = 0;
         var _loc61_:SoulBeadVo = null;
         var _loc32_:String = null;
         var _loc35_:SoulStoneVo = null;
         var _loc29_:BuffSceneConfigVo = null;
         _loc35_ = null;
         _loc29_ = null;
         var _loc51_:TextField = null;
         var _loc20_:Object = null;
         var _loc36_:YiPanVo = null;
         var _loc57_:* = 0;
         var _loc17_:String = null;
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.width = 250;
         background.height = 190;
         this.addChild(background);
         var _loc30_:MovieClip = MaterialManager.getIns().getMovieClip("tips_quality");
         var _loc4_:MovieClip = MaterialManager.getIns().getMovieClip("tips_type");
         this.addChild(_loc30_);
         _loc30_.x = 20;
         _loc30_.y = 50;
         this.addChild(_loc4_);
         _loc4_.x = 20;
         _loc4_.y = 75;
         var _loc26_:TextField = setTextField(prop.Name,25,25,prop.Quality.color);
         _loc26_.width = 200;
         var _loc22_:TextField = setTextField(prop.Quality.text,65,50,prop.Quality.color);
         var _loc60_:TextField = setTextField(PropType.getText(prop.propType),65,75);
         var _loc7_:int = 100;
         var _loc16_:ItemVo = prop.itemVo;
         var _loc49_:int = _loc16_ != null ? _loc16_.level : 0;
         var _loc12_:int = int(prop.Quality.quality);
         if(1000 < _loc12_ && _loc12_ < 2000)
         {
            _loc22_.filters = [getGlowFilter(),getGradientGlowFilter(prop.Quality.color)];
         }
         if(prop.propVo)
         {
            _loc55_ = _loc16_ == null ? 1 : _loc16_.count;
            _loc55_ = _loc55_ == 0 ? 1 : _loc55_;
            _loc8_ = prop.propVo.describe;
            if(prop.propVo.propType >= 200 && prop.propVo.propType <= 299)
            {
               _loc31_ = AttributeValue.getNameValues(prop.propVo);
               _loc54_ = 0;
               while(_loc54_ < _loc31_.length)
               {
                  _loc62_ = _loc31_[_loc54_];
                  if(_loc62_.name)
                  {
                     if(_loc62_.num < 1)
                     {
                        _loc62_.num = PercentText.ratio(_loc62_.num);
                     }
                     _loc8_ = _loc62_.name + "+" + _loc62_.num;
                  }
                  _loc54_++;
               }
            }
            _loc23_ = Unify.sellPrice(prop.propVo.price * _loc55_,position);
            _loc39_ = setTextField(_loc8_,25,_loc7_,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 10;
            if(prop.propType == 980 || prop.propType == 590 || prop.propType == 490 || prop.propType == 350)
            {
               _loc10_ = UserModelManager.getIns().playerUserVo1.level;
               _loc44_ = Number(prop.propVo.attributV4.split(";")[_loc10_ - 1]);
               _loc45_ = _loc44_ < 10000 ? _loc44_ : _loc44_ / 10000 + "万";
               _loc39_.text = _loc8_.replace("num",_loc45_);
            }
            showPrice(prop,_loc23_,_loc7_,15306543);
            if(_loc7_ > background.height - 40)
            {
               background.height = _loc7_ + 50;
            }
         }
         else if(prop.equipmentVo)
         {
            _loc60_.text = ItemPart.getPartName(prop.equipmentVo.part) + "·" + ItemPart.getRoleName(prop.equipmentVo.roleConditions);
            if(_loc49_ > 0)
            {
               _loc26_.appendText("(+" + _loc49_ + ")");
            }
            _loc23_ = Unify.sellPrice(prop.equipmentVo.price,position);
            _loc31_ = AttributeValue.getNameValues(prop.equipmentVo,_loc49_);
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = 100 + 25 * _loc54_;
               setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               _loc54_++;
            }
            if(_loc16_)
            {
               if(_loc16_.inlayInfo.length > 0)
               {
                  _loc7_ += 25;
                  setTextField("宝石加成",25,_loc7_,1030108,15);
               }
               _loc54_ = 0;
               while(_loc54_ < _loc16_.inlayInfo.length)
               {
                  _loc3_ = _loc16_.inlayInfo[_loc54_];
                  _loc5_ = ItemVoManager.getIns().getPropVoById(_loc3_.itemId);
                  if(_loc5_)
                  {
                     _loc31_ = AttributeValue.getNameValues(_loc5_,0);
                     _loc7_ += 25;
                     if(_loc31_.length > 1)
                     {
                        _loc24_ = "";
                        _loc53_ = 0;
                        while(_loc53_ < _loc31_.length)
                        {
                           _loc62_ = _loc31_[_loc53_];
                           _loc24_ += _loc62_.name + _loc62_.sign + _loc62_.num + " ";
                           _loc53_++;
                        }
                        _loc7_ += 25 * (_loc53_ + 1);
                        setTextField(_loc24_,25,_loc7_,15306543,15);
                     }
                     else
                     {
                        _loc62_ = _loc31_[0];
                        if(_loc62_.num < 1)
                        {
                           _loc62_.num = PercentText.ratio(_loc62_.num);
                        }
                        setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,16776960,15);
                     }
                  }
                  _loc54_++;
               }
               if(_loc16_.yiPanInfo)
               {
                  _loc54_ = 0;
                  while(_loc54_ < _loc16_.yiPanInfo.length)
                  {
                     _loc7_ += 25 * (_loc54_ + 1);
                     _loc37_ = _loc16_.yiPanInfo[_loc54_];
                     _loc21_ = new Prop(_loc37_.id);
                     _loc21_.scaleX = _loc21_.scaleY = 0.4;
                     _loc21_.x = _loc21_.y = 4;
                     _loc47_ = MaterialManager.getIns().getMovieClip("yiPanBg");
                     this.addChild(_loc47_);
                     _loc47_.addChild(_loc21_);
                     _loc47_.x = 25;
                     _loc47_.y = _loc7_;
                     _loc24_ = _loc21_.yiPanVo.name;
                     setTextField(_loc24_,60,_loc7_ + 5,16740721,15);
                     _loc54_++;
                  }
                  _loc7_ += 10;
               }
            }
            if(prop.equipmentVo.skillId > 0)
            {
               _loc59_ = SkillModelManager.getIns().getSkillConfigVOByID(prop.equipmentVo.skillId);
               _loc41_ = setTextField(_loc59_.name + ": " + _loc59_.description,25,_loc7_ += 25,prop.Quality.color,15);
               _loc7_ = _loc41_.y + _loc41_.height - 20;
            }
            _loc39_ = setTextField(prop.equipmentVo.describe,25,_loc7_ += 25,16777215,14);
            _loc7_ = _loc39_.y + _loc39_.height + 10;
            if(prop.equipmentVo.roleConditions == 11)
            {
               _loc43_ = Unify.vos("HorseEquipmentBuff.xml");
               for each(var _loc38_ in _loc43_)
               {
                  _loc13_ = _loc38_.equipmentId.split(";");
                  if(_loc13_.indexOf(String(prop.ID)) >= 0)
                  {
                     _loc1_ = JudgmentManager.horseEquipBuff(prop.itemVo.entityId,_loc38_);
                     _loc33_ = _loc39_.text;
                     _loc6_ = _loc38_.describe.split("\n");
                     _loc63_ = _loc1_ >= 2 ? "#ff8831" : "#999999";
                     _loc50_ = _loc1_ >= 4 ? "#ff8831" : "#999999";
                     if(_loc6_.length == 1)
                     {
                        _loc39_.htmlText = _loc33_ + "\n\n" + TipsManager.selectColor(_loc38_.describe,_loc50_);
                     }
                     else
                     {
                        _loc48_ = TipsManager.selectColor(_loc6_[0],_loc63_);
                        _loc46_ = TipsManager.selectColor(_loc6_[1],_loc50_);
                        _loc39_.htmlText = _loc33_ + "\n\n" + _loc48_ + "\n" + _loc46_;
                     }
                     _loc7_ = _loc39_.y + _loc39_.height + 10;
                     break;
                  }
               }
            }
            showPrice(prop,_loc23_,_loc7_,15306543);
            background.height = _loc7_ + 50;
         }
         else if(prop.fashionVo)
         {
            _loc23_ = Unify.sellPrice(prop.fashionVo.price,position);
            _loc60_.text = ItemPart.getPartName(prop.fashionVo.part) + "·" + ItemPart.getRoleName(prop.fashionVo.roleConditions);
            _loc31_ = AttributeValue.getNameValues(prop.fashionVo,0);
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = 100 + 25 * _loc54_;
               setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               _loc54_++;
            }
            if(prop.fashionVo.suitId > 0)
            {
               _loc25_ = _loc7_ += 25;
               _loc31_ = AttributeValue.getFashionSuitValues(prop.fashionVo.suitId,_loc49_,position,_loc16_.id,prop.Quality.color,userVo);
               _loc54_ = 0;
               while(_loc54_ < _loc31_.length)
               {
                  _loc62_ = _loc31_[_loc54_];
                  _loc7_ = _loc25_ + 25 * _loc54_;
                  setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,_loc62_.color,15);
                  _loc54_++;
               }
            }
            _loc39_ = setTextField(prop.fashionVo.describe,25,_loc7_ += 25,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 5;
            if(position != "mall")
            {
               _loc19_ = AttributeValue.getFashionTime(_loc16_.startTime,_loc16_.time);
               setTextField(_loc19_.name + _loc19_.num,25,_loc7_,_loc19_.color,15);
            }
            _loc7_ += 25;
            showPrice(prop,_loc23_,_loc7_,15306543);
            background.height = _loc7_ + 50;
         }
         else if(prop.magicweaponVo)
         {
            _loc60_.text = ItemPart.getPartName(prop.magicweaponVo.part);
            _loc9_ = MaterialManager.getIns().getMovieClip("tips_level");
            _loc27_ = MaterialManager.getIns().getMovieClip("tips_growth_rate");
            _loc2_ = MaterialManager.getIns().getMovieClip("tips_five_elements");
            this.addChild(_loc9_);
            _loc9_.x = 20;
            _loc9_.y = 100;
            this.addChild(_loc27_);
            _loc27_.x = 20;
            _loc27_.y = 125;
            this.addChild(_loc2_);
            _loc2_.x = 20;
            _loc2_.y = 150;
            _loc49_ = _loc49_ == 0 ? 1 : _loc49_;
            setTextField("Lv." + _loc49_,65,100);
            _loc28_ = 1;
            if(_loc16_ != null)
            {
               if(_loc16_.fiveElementNames != "")
               {
                  _loc28_ = _loc16_.growthRate;
                  setTextField(_loc28_ + "",80,125);
                  setTextField(_loc16_.fiveElementNames,65,150);
               }
               else
               {
                  setTextField(prop.magicweaponVo.growthRate.split(";").join("~") + "",80,125);
                  setTextField("?",65,150);
               }
            }
            _loc23_ = Unify.sellPrice(prop.magicweaponVo.price,position);
            _loc31_ = AttributeValue.getNameValues(prop.magicweaponVo,0,true,_loc28_);
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = 175 + 25 * _loc54_;
               setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               _loc54_++;
            }
            _loc39_ = setTextField(prop.magicweaponVo.describe,25,_loc7_ += 25,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 10;
            showPrice(prop,_loc23_,_loc7_,15306543);
            background.height = _loc7_ + 50;
         }
         else if(prop.titleVo)
         {
            _loc60_.text = ItemPart.getPartName(prop.titleVo.part) + "·" + ItemPart.getRoleName(prop.titleVo.roleConditions);
            _loc31_ = AttributeValue.getNameValues(prop.titleVo);
            if(prop.titleVo.buffSceneId != "-1")
            {
               _loc40_ = Number(prop.titleVo.buffSceneId0);
               _loc42_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc40_);
               if(_loc42_)
               {
                  _loc34_ = _loc42_.describe.split("\n");
                  _loc54_ = 0;
                  while(_loc54_ < _loc34_.length)
                  {
                     _loc31_.push({"buffStr":_loc34_[_loc54_]});
                     _loc54_++;
                  }
               }
            }
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = 100 + 25 * _loc54_;
               if(_loc62_.buffStr)
               {
                  setTextField(_loc62_.buffStr,25,_loc7_,15306543,15);
               }
               else
               {
                  setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               }
               _loc54_++;
            }
            if(prop.titleVo.isShowBuff)
            {
               _loc15_ = AttributeValue.vipTitleBuff(prop.titleVo);
               _loc54_ = 0;
               while(_loc54_ < _loc15_.length)
               {
                  _loc7_ = 100 + 25 * _loc54_;
                  setTextField(_loc15_[_loc54_],25,_loc7_,15306543,15);
                  _loc54_++;
               }
            }
            _loc39_ = setTextField(prop.titleVo.describe,25,_loc7_ += 25,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 20;
            background.height = _loc7_;
         }
         else if(prop.featherVo)
         {
            _loc60_.text = ItemPart.getPartName("feather") + "·" + ItemPart.getRoleName(0);
            if(_loc49_ > 0)
            {
               _loc26_.appendText("(+" + _loc49_ + ")");
            }
            _loc52_ = 100;
            if(!_loc16_ || !_loc16_.entityId)
            {
               _loc56_ = MaterialManager.getIns().getMovieClip("tips_attr");
               this.addChild(_loc56_);
               _loc56_.x = 20;
               _loc56_.y = 100;
               setTextField("可开启" + prop.featherVo.attributeNum + "种",65,100);
               _loc52_ = 125;
            }
            _loc23_ = Unify.sellPrice(prop.featherVo.price,position);
            _loc31_ = AttributeValue.getNameValues(prop.featherVo,_loc49_);
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = _loc52_ + 25 * _loc54_;
               setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               _loc54_++;
            }
            _loc39_ = setTextField(prop.featherVo.describe,25,_loc7_ += 25,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 20;
            background.height = _loc7_;
         }
         else if(prop is PropUnDec)
         {
            _loc58_ = PropUnDec(prop);
            _loc60_.text = ItemPart.getUnionDecorate(_loc58_.type);
            _loc39_ = setTextField(_loc58_.unionDecorateVo.describe,25,_loc7_,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 20;
            background.height = _loc7_;
         }
         else if(prop.soulVo)
         {
            _loc60_.text = ItemPart.getPartName(prop.soulVo.part) + "·" + ItemPart.getRoleName(prop.soulVo.roleConditions);
            if(_loc49_ > 0)
            {
               _loc26_.appendText("(+" + _loc49_ + ")");
            }
            _loc23_ = Unify.sellPrice(prop.soulVo.price,position);
            _loc31_ = AttributeValue.getNameValues(prop.soulVo,_loc49_);
            _loc54_ = 0;
            while(_loc54_ < _loc31_.length)
            {
               _loc62_ = _loc31_[_loc54_];
               _loc7_ = 100 + 25 * _loc54_;
               setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_,15306543,15);
               _loc54_++;
            }
            if(_loc16_ && _loc16_.soulBeads)
            {
               _loc14_ = [];
               for(var _loc11_ in _loc16_.soulBeads)
               {
                  _loc40_ = Number(_loc16_.soulBeads[_loc11_]);
                  _loc14_.push(Unify.vo(_loc40_,"SoulBead.xml"));
               }
               var _loc100_:TextField = null;
               if(_loc14_.length > 0)
               {
                  _loc18_ = 0;
                  _loc54_ = 0;
                  while(_loc54_ < _loc14_.length)
                  {
                     _loc61_ = _loc14_[_loc54_];
                     if(_loc61_.isZhu() > 0)
                     {
                        if(_loc18_ == 0)
                        {
                           setTextField("莲珠加成：",25,_loc7_ += 25,16776960,15);
                        }
                        _loc18_++;
                        _loc32_ = "魂器" + AttributeValue.attributeToName(_loc61_.attribute) + "值增幅:" + PercentText.ratio(_loc61_.attributeT1);
                        setTextField(_loc32_,25,_loc7_ += 25,16776960,15);
                        _loc14_.splice(_loc54_--,1);
                     }
                     _loc54_++;
                  }
                  if(_loc14_.length > 0)
                  {
                     _loc18_ = 0;
                     _loc54_ = 0;
                     while(_loc54_ < _loc14_.length)
                     {
                        _loc61_ = _loc14_[_loc54_];
                        if(_loc18_ == 0)
                        {
                           setTextField("魂石加成:",25,_loc7_ += 25,16776960,15);
                        }
                        _loc18_++;
                        if(_loc61_.soulStoneId > 0)
                        {
                           _loc35_ = Unify.vo(_loc61_.soulStoneId,"SoulStone.xml");
                           _loc32_ = _loc35_.text;
                        }
                        else if(_loc61_.buffScene > 0)
                        {
                           _loc29_ = ItemVoManager.getIns().getBuffSceneConfigVoById(_loc61_.buffScene);
                           _loc32_ = _loc29_.describe;
                        }
                        if(_loc100_)
                        {
                           _loc100_ = setTextField(_loc32_,25,_loc7_ += _loc100_.height,16776960,15);
                        }
                        else
                        {
                           _loc100_ = setTextField(_loc32_,25,_loc7_ += 25,16776960,15);
                        }
                        _loc14_.splice(_loc54_--,1);
                        _loc54_++;
                     }
                  }
               }
            }
            if(_loc100_)
            {
               _loc7_ = _loc100_.y + _loc100_.height + 10;
            }
            else
            {
               _loc7_ += 25;
            }
            _loc39_ = setTextField(prop.soulVo.describe,25,_loc7_,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height + 10;
            showPrice(prop,_loc23_,_loc7_,15306543);
            background.height = _loc7_ + 50;
         }
         else if(prop.soulBeadVo)
         {
            _loc60_.text = prop.soulBeadVo.showType;
            _loc32_ = "";
            if(prop.soulBeadVo.isZhu())
            {
               _loc32_ = "魂器" + AttributeValue.attributeToName(prop.soulBeadVo.attribute) + "值增幅:" + PercentText.ratio(prop.soulBeadVo.attributeT1);
            }
            else if(prop.soulBeadVo.soulStoneId > 0)
            {
               _loc35_ = Unify.vo(prop.soulBeadVo.soulStoneId,"SoulStone.xml");
               _loc32_ = _loc35_.text;
            }
            else if(prop.soulBeadVo.buffScene > 0)
            {
               _loc29_ = ItemVoManager.getIns().getBuffSceneConfigVoById(prop.soulBeadVo.buffScene);
               _loc32_ = _loc29_.describe;
            }
            _loc51_ = setTextField(_loc32_,25,_loc7_,16777215,15);
            _loc7_ = _loc51_.y + _loc51_.height;
            _loc39_ = setTextField(prop.soulBeadVo.describe,25,_loc7_,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height;
            _loc23_ = Unify.sellPrice(prop.soulBeadVo.price,position);
            showPrice(prop,_loc23_,_loc7_,15306543);
            background.height = _loc7_ + 50;
         }
         else if(prop.yiPanVo)
         {
            _loc60_.text = prop.yiPanVo.showType;
            _loc20_ = Unify.cloneToObject(prop.itemVo.orgData);
            _loc36_ = Unify.vo(prop.yiPanVo.id,"YiPan.xml");
            _loc57_ = 16765468;
            _loc7_ = 75;
            _loc62_ = RefineModelManager.getIns().getYiPanBasicValue(_loc16_);
            if(_loc62_)
            {
               setTextField("基础",25,_loc7_ += 25,_loc57_,15);
               if(_loc16_.data && _loc16_.data.hasOwnProperty("yiPanAttName"))
               {
                  setTextField(_loc16_.data.yiPanAttName,25,_loc7_ += 25,15306543,15);
               }
               else
               {
                  setTextField(_loc62_.name + _loc62_.sign + _loc62_.num,25,_loc7_ += 25,15306543,15);
               }
               var _loc64_:* = _loc17_ = _loc16_.attrs[0];
               var _loc65_:* = _loc20_[_loc64_] - _loc62_.oldNum;
               _loc20_[_loc64_] = _loc65_;
            }
            else if(_loc16_.data && _loc16_.data.hasOwnProperty("yiPanAttName"))
            {
               setTextField("基础",25,_loc7_ += 25,_loc57_,15);
               setTextField(_loc16_.data.yiPanAttName,25,_loc7_ += 25,15306543,15);
            }
            _loc31_ = AttributeValue.getNameValues(_loc20_,0);
            if(_loc31_.length > 0)
            {
               setTextField("强化",25,_loc7_ += 25,_loc57_,15);
               _loc54_ = 0;
               while(_loc54_ < _loc31_.length)
               {
                  _loc62_ = _loc31_[_loc54_];
                  setTextField(_loc62_.name + "+" + _loc62_.num,25,_loc7_ += 25,15306543,15);
                  _loc54_++;
               }
            }
            _loc39_ = setTextField(_loc36_.describe,25,_loc7_ += 25,16777215,15);
            _loc7_ = _loc39_.y + _loc39_.height;
            background.height = _loc7_ + 25;
         }
      }
      
      private function showPrice(param1:Prop, param2:Number, param3:int, param4:uint) : void
      {
         if(param1.data.YB)
         {
            setTextField("价值: " + param1.data.YB,25,param3,param4,15);
         }
         else
         {
            setTextField("价值: " + param2 + "灵魂",25,param3,param4,15);
         }
      }
   }
}

